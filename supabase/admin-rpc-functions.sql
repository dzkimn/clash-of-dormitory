-- ============================================================
-- ADMIN RPC FUNCTIONS (SECURITY DEFINER)
-- Jalankan di Supabase SQL Editor
-- ============================================================

-- 1. Ambil data lengkap dashboard admin (stats + daftar sesi realtime)
CREATE OR REPLACE FUNCTION get_admin_dashboard_data()
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_total_registered INT := 0;
  v_active_exam       INT := 0;
  v_completed_exam    INT := 0;
  v_total_switches    INT := 0;
  v_sessions          JSON;
  v_result            JSON;
BEGIN
  -- Stats
  SELECT COUNT(*) INTO v_total_registered FROM participants;
  SELECT COUNT(*) INTO v_active_exam FROM exam_sessions WHERE status = 'in_progress';
  SELECT COUNT(*) INTO v_completed_exam FROM exam_sessions WHERE status IN ('submitted', 'timed_out');
  SELECT COALESCE(SUM(tab_switch_count), 0) INTO v_total_switches FROM exam_sessions;

  -- Live sessions
  SELECT json_agg(s ORDER BY s.started_at DESC) INTO v_sessions
  FROM (
    SELECT
      es.id,
      es.status,
      es.started_at,
      es.tab_switch_count,
      es.memory_progress,
      es.spatial_progress,
      es.numeric_progress,
      es.logic_progress,
      json_build_object(
        'id', p.id,
        'full_name', p.full_name,
        'nim', p.nim,
        'building', p.building,
        'status', p.status
      ) AS participant
    FROM exam_sessions es
    JOIN participants p ON p.id = es.participant_id
  ) s;

  SELECT json_build_object(
    'total_registered', v_total_registered,
    'active_exam',       v_active_exam,
    'completed_exam',    v_completed_exam,
    'total_switches',    v_total_switches,
    'sessions',          COALESCE(v_sessions, '[]'::json)
  ) INTO v_result;

  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION get_admin_dashboard_data TO anon;
GRANT EXECUTE ON FUNCTION get_admin_dashboard_data TO public;


-- 2. Ambil data hasil & ranking peserta untuk Admin
CREATE OR REPLACE FUNCTION get_admin_results_data()
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_results JSON;
BEGIN
  SELECT json_agg(r ORDER BY r.score_total DESC) INTO v_results
  FROM (
    SELECT
      res.id,
      res.participant_id,
      res.session_id,
      res.score_memory,
      res.score_spatial,
      res.score_numeric,
      res.score_logic,
      res.score_total,
      res.rank_in_building,
      res.is_cast_selected,
      res.is_specialist_pick,
      res.specialist_field,
      json_build_object(
        'id', p.id,
        'full_name', p.full_name,
        'nim', p.nim,
        'building', p.building,
        'major', p.major,
        'status', p.status
      ) AS participant
    FROM results res
    JOIN participants p ON p.id = res.participant_id
  ) r;

  RETURN COALESCE(v_results, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION get_admin_results_data TO anon;
GRANT EXECUTE ON FUNCTION get_admin_results_data TO public;


-- 3. Ambil seluruh daftar peserta untuk Admin
CREATE OR REPLACE FUNCTION get_admin_participants_data()
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_participants JSON;
BEGIN
  SELECT json_agg(p ORDER BY p.created_at DESC) INTO v_participants
  FROM (
    SELECT id, created_at, full_name, nim, building, room_number, major, photo_url, token, token_used, status
    FROM participants
  ) p;

  RETURN COALESCE(v_participants, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION get_admin_participants_data TO anon;
GRANT EXECUTE ON FUNCTION get_admin_participants_data TO public;


-- 4. Ambil Top 4 Cast Reveal per gedung
CREATE OR REPLACE FUNCTION get_cast_reveal(p_building TEXT)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_results JSON;
BEGIN
  SELECT json_agg(r ORDER BY r.score_total DESC) INTO v_results
  FROM (
    SELECT
      res.id,
      res.score_total,
      json_build_object(
        'id', p.id,
        'full_name', p.full_name,
        'nim', p.nim,
        'building', p.building,
        'room_number', p.room_number,
        'major', p.major,
        'photo_url', p.photo_url
      ) AS participant
    FROM results res
    JOIN participants p ON p.id = res.participant_id
    WHERE trim(p.building) = trim(p_building)
    ORDER BY res.score_total DESC
    LIMIT 4
  ) r;

  RETURN COALESCE(v_results, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION get_cast_reveal TO anon;
GRANT EXECUTE ON FUNCTION get_cast_reveal TO public;
