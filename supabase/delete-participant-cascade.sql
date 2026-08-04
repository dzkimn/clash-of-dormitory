-- ============================================================
-- RPC FUNCTION: DELETE PARTICIPANT CASCADE & DISQUALIFY
-- Run this in Supabase SQL Editor
-- ============================================================

CREATE OR REPLACE FUNCTION delete_participant_cascade(p_participant_id UUID)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  -- 1. Hapus hasil di tabel results
  DELETE FROM results WHERE participant_id = p_participant_id;

  -- 2. Hapus jawaban di tabel answers yang terkait dengan sesi ujian peserta ini
  DELETE FROM answers 
  WHERE session_id IN (
    SELECT id FROM exam_sessions WHERE participant_id = p_participant_id
  );

  -- 3. Hapus sesi ujian di tabel exam_sessions
  DELETE FROM exam_sessions WHERE participant_id = p_participant_id;

  -- 4. Hapus data peserta di tabel participants
  DELETE FROM participants WHERE id = p_participant_id;

  RETURN json_build_object('success', true, 'participant_id', p_participant_id);
END;
$$;

GRANT EXECUTE ON FUNCTION delete_participant_cascade TO anon;
GRANT EXECUTE ON FUNCTION delete_participant_cascade TO public;
