-- ============================================================
-- SECURITY DEFINER FUNCTIONS untuk bypass RLS
-- Jalankan di Supabase SQL Editor
-- ============================================================

-- 1. Login dengan token
CREATE OR REPLACE FUNCTION login_with_token(p_token TEXT)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_result JSON;
BEGIN
  SELECT row_to_json(p) INTO v_result
  FROM (
    SELECT id, full_name, nim, building, room_number, major,
           photo_url, token, token_used, status, created_at
    FROM participants
    WHERE token = trim(p_token)
  ) p;

  -- Token tidak ditemukan
  IF v_result IS NULL THEN
    RAISE EXCEPTION 'TOKEN_NOT_FOUND';
  END IF;

  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION login_with_token TO anon;
GRANT EXECUTE ON FUNCTION login_with_token TO public;


-- 2. Cek NIM sudah ada atau belum
CREATE OR REPLACE FUNCTION check_nim_exists(p_nim TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM participants WHERE nim = trim(p_nim)
  );
END;
$$;

GRANT EXECUTE ON FUNCTION check_nim_exists TO anon;
GRANT EXECUTE ON FUNCTION check_nim_exists TO public;


-- 3. Ambil config ujian
CREATE OR REPLACE FUNCTION get_exam_config()
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_result JSON;
BEGIN
  SELECT row_to_json(c) INTO v_result
  FROM exam_config c
  WHERE id = 1;

  -- Jika belum ada config, return default
  IF v_result IS NULL THEN
    RETURN '{"exam_open":false,"registration_open":true,"total_duration_minutes":180,"break_duration_minutes":5}'::json;
  END IF;

  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION get_exam_config TO anon;
GRANT EXECUTE ON FUNCTION get_exam_config TO public;
