-- ============================================================
-- CLASH OF DORMITORY SEASON 3 — SCHEMA UPDATE V2
-- Fitur: Email Peserta, 3 Prestasi, dan RPC Register Baru
-- Jalankan di Supabase Dashboard → SQL Editor → Run
-- ============================================================

-- 1. Tambah kolom email & achievements ke tabel participants
ALTER TABLE participants ADD COLUMN IF NOT EXISTS email TEXT;
ALTER TABLE participants ADD COLUMN IF NOT EXISTS achievements JSONB;

-- Hapus fungsi lama jika ada (agar tidak konflik signature parameter)
DROP FUNCTION IF EXISTS register_participant(TEXT, TEXT, TEXT, TEXT, TEXT, TEXT);
DROP FUNCTION IF EXISTS register_participant(TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, JSONB);

-- 2. Update RPC Function register_participant (SECURITY DEFINER)
CREATE OR REPLACE FUNCTION register_participant(
  p_full_name    TEXT,
  p_nim          TEXT,
  p_building     TEXT,
  p_room_number  TEXT,
  p_major        TEXT,
  p_photo_url    TEXT DEFAULT NULL,
  p_email        TEXT DEFAULT NULL,
  p_achievements JSONB DEFAULT '[]'::jsonb
)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_token  TEXT := gen_random_uuid()::text;
  v_result JSON;
BEGIN
  -- Cek NIM sudah ada atau belum
  IF EXISTS (SELECT 1 FROM participants WHERE nim = trim(p_nim)) THEN
    RAISE EXCEPTION 'NIM_ALREADY_EXISTS';
  END IF;
  
  -- Insert peserta baru dengan Email & Prestasi
  INSERT INTO participants (
    full_name, nim, building, room_number, major, photo_url, email, achievements, token
  )
  VALUES (
    trim(p_full_name), trim(p_nim), trim(p_building), trim(p_room_number),
    trim(p_major), p_photo_url, trim(p_email), p_achievements, v_token
  );
  
  -- Return data peserta lengkap
  SELECT row_to_json(p) INTO v_result
  FROM (
    SELECT id, full_name, nim, building, room_number, major, email, achievements, photo_url, token, status
    FROM participants WHERE nim = trim(p_nim)
  ) p;
  
  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION register_participant TO anon;
GRANT EXECUTE ON FUNCTION register_participant TO public;


-- 3. Update get_admin_participants_data agar menampilkan Email & Prestasi di Admin Panel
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
    SELECT id, created_at, full_name, nim, building, room_number, major, email, achievements, photo_url, token, token_used, status
    FROM participants
  ) p;

  RETURN COALESCE(v_participants, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION get_admin_participants_data TO anon;
GRANT EXECUTE ON FUNCTION get_admin_participants_data TO public;
