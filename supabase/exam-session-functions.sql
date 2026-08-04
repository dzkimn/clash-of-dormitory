-- ============================================================
-- RPC FUNCTIONS — EXAM SESSION (SECURITY DEFINER)
-- Jalankan di Supabase SQL Editor
-- ============================================================

-- 1. Ambil semua soal aktif (semua bidang sekaligus)
CREATE OR REPLACE FUNCTION fetch_all_questions()
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_result JSON;
BEGIN
  SELECT json_agg(q ORDER BY q.field, q.sort_order) INTO v_result
  FROM (
    SELECT id, field, group_name, question_type,
           question_text, question_latex,
           obs_enabled, obs_type, obs_duration, obs_media_url, obs_text,
           flash_slides,
           option_a, option_b, option_c, option_d,
           options_are_images, correct_answer,
           points, penalty, sort_order
    FROM questions
    WHERE is_active = true
  ) q;

  RETURN COALESCE(v_result, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION fetch_all_questions TO anon;
GRANT EXECUTE ON FUNCTION fetch_all_questions TO public;


-- 1b. Ambil jawaban peserta yang sudah tersimpan dalam sesi
CREATE OR REPLACE FUNCTION fetch_session_answers(p_session_id UUID)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_result JSON;
BEGIN
  SELECT json_agg(a) INTO v_result
  FROM (
    SELECT question_id, selected_option
    FROM answers
    WHERE session_id = p_session_id
  ) a;

  RETURN COALESCE(v_result, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION fetch_session_answers TO anon;
GRANT EXECUTE ON FUNCTION fetch_session_answers TO public;


-- 2. Buat sesi ujian baru
CREATE OR REPLACE FUNCTION create_exam_session(
  p_participant_id  UUID,
  p_question_order  JSONB DEFAULT NULL
)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_session_id UUID;
  v_result     JSON;
BEGIN
  -- Cek apakah sudah ada sesi yang submitted untuk peserta ini
  -- (jika sudah submit, tidak bisa mulai lagi)
  IF EXISTS (
    SELECT 1 FROM exam_sessions
    WHERE participant_id = p_participant_id
    AND status IN ('submitted', 'timed_out')
  ) THEN
    RAISE EXCEPTION 'SESSION_ALREADY_SUBMITTED';
  END IF;

  -- Jika sudah ada sesi in_progress, kembalikan sesi yang ada (resume)
  SELECT id INTO v_session_id
  FROM exam_sessions
  WHERE participant_id = p_participant_id
  AND status = 'in_progress'
  LIMIT 1;

  IF v_session_id IS NULL THEN
    -- Buat sesi baru
    INSERT INTO exam_sessions (
      participant_id, status, started_at, question_order
    )
    VALUES (
      p_participant_id, 'in_progress', now(), p_question_order
    )
    RETURNING id INTO v_session_id;
  END IF;

  -- Return data sesi
  SELECT row_to_json(s) INTO v_result
  FROM (
    SELECT id, participant_id, status, started_at,
           current_field, current_question_index,
           tab_switch_count, question_order,
           memory_progress, spatial_progress,
           numeric_progress, logic_progress
    FROM exam_sessions
    WHERE id = v_session_id
  ) s;

  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION create_exam_session TO anon;
GRANT EXECUTE ON FUNCTION create_exam_session TO public;


-- 3. Simpan/update jawaban peserta (auto-save)
CREATE OR REPLACE FUNCTION save_answer(
  p_session_id      UUID,
  p_question_id     UUID,
  p_selected_option INT  -- NULL = belum dijawab
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  INSERT INTO answers (session_id, question_id, selected_option, answered_at)
  VALUES (p_session_id, p_question_id, p_selected_option, now())
  ON CONFLICT (session_id, question_id)
  DO UPDATE SET
    selected_option = EXCLUDED.selected_option,
    answered_at     = EXCLUDED.answered_at;
END;
$$;

GRANT EXECUTE ON FUNCTION save_answer TO anon;
GRANT EXECUTE ON FUNCTION save_answer TO public;


-- 4. Submit ujian & hitung skor
CREATE OR REPLACE FUNCTION submit_exam(
  p_session_id     UUID,
  p_participant_id UUID
)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_score_memory  INT := 0;
  v_score_spatial INT := 0;
  v_score_numeric INT := 0;
  v_score_logic   INT := 0;
  v_score_total   INT := 0;
  v_result        JSON;
BEGIN
  -- Hitung skor per bidang
  SELECT
    COALESCE(SUM(CASE WHEN q.field = 'memory'  AND a.selected_option = q.correct_answer THEN q.points
                      WHEN q.field = 'memory'  AND a.selected_option IS NOT NULL AND a.selected_option != q.correct_answer THEN -q.penalty
                      ELSE 0 END), 0),
    COALESCE(SUM(CASE WHEN q.field = 'spatial' AND a.selected_option = q.correct_answer THEN q.points
                      WHEN q.field = 'spatial' AND a.selected_option IS NOT NULL AND a.selected_option != q.correct_answer THEN -q.penalty
                      ELSE 0 END), 0),
    COALESCE(SUM(CASE WHEN q.field = 'numeric' AND a.selected_option = q.correct_answer THEN q.points
                      WHEN q.field = 'numeric' AND a.selected_option IS NOT NULL AND a.selected_option != q.correct_answer THEN -q.penalty
                      ELSE 0 END), 0),
    COALESCE(SUM(CASE WHEN q.field = 'logic'   AND a.selected_option = q.correct_answer THEN q.points
                      WHEN q.field = 'logic'   AND a.selected_option IS NOT NULL AND a.selected_option != q.correct_answer THEN -q.penalty
                      ELSE 0 END), 0)
  INTO v_score_memory, v_score_spatial, v_score_numeric, v_score_logic
  FROM answers a
  JOIN questions q ON q.id = a.question_id
  WHERE a.session_id = p_session_id;

  v_score_total := v_score_memory + v_score_spatial + v_score_numeric + v_score_logic;

  -- Update status sesi
  UPDATE exam_sessions
  SET status = 'submitted', submitted_at = now()
  WHERE id = p_session_id;

  -- Update status peserta
  UPDATE participants
  SET status = 'submitted'
  WHERE id = p_participant_id;

  -- Simpan hasil (insert atau update jika sudah ada)
  INSERT INTO results (
    participant_id, session_id,
    score_memory, score_spatial, score_numeric, score_logic, score_total
  )
  VALUES (
    p_participant_id, p_session_id,
    v_score_memory, v_score_spatial, v_score_numeric, v_score_logic, v_score_total
  )
  ON CONFLICT (participant_id) DO UPDATE SET
    score_memory  = EXCLUDED.score_memory,
    score_spatial = EXCLUDED.score_spatial,
    score_numeric = EXCLUDED.score_numeric,
    score_logic   = EXCLUDED.score_logic,
    score_total   = EXCLUDED.score_total;

  -- Return hasil skor
  SELECT json_build_object(
    'score_memory',  v_score_memory,
    'score_spatial', v_score_spatial,
    'score_numeric', v_score_numeric,
    'score_logic',   v_score_logic,
    'score_total',   v_score_total
  ) INTO v_result;

  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION submit_exam TO anon;
GRANT EXECUTE ON FUNCTION submit_exam TO public;


-- 5. Update progress sesi (posisi soal saat ini)
CREATE OR REPLACE FUNCTION update_session_progress(
  p_session_id            UUID,
  p_current_field         TEXT,
  p_current_question_index INT,
  p_memory_progress       INT DEFAULT NULL,
  p_spatial_progress      INT DEFAULT NULL,
  p_numeric_progress      INT DEFAULT NULL,
  p_logic_progress        INT DEFAULT NULL
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  UPDATE exam_sessions SET
    current_field          = p_current_field,
    current_question_index = p_current_question_index,
    memory_progress        = COALESCE(p_memory_progress,  memory_progress),
    spatial_progress       = COALESCE(p_spatial_progress, spatial_progress),
    numeric_progress       = COALESCE(p_numeric_progress, numeric_progress),
    logic_progress         = COALESCE(p_logic_progress,   logic_progress),
    last_active_at         = now()
  WHERE id = p_session_id;
END;
$$;

GRANT EXECUTE ON FUNCTION update_session_progress TO anon;
GRANT EXECUTE ON FUNCTION update_session_progress TO public;


-- 6. Increment tab switch (anti-cheat)
CREATE OR REPLACE FUNCTION increment_tab_switch(p_session_id UUID)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  UPDATE exam_sessions
  SET tab_switch_count = tab_switch_count + 1,
      last_active_at   = now()
  WHERE id = p_session_id;
END;
$$;

GRANT EXECUTE ON FUNCTION increment_tab_switch TO anon;
GRANT EXECUTE ON FUNCTION increment_tab_switch TO public;
