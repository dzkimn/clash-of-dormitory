-- ============================================================
-- CLASH OF DORMITORY SEASON 3 — MODULAR ECOSYSTEM SCHEMA
-- Run this in Supabase SQL Editor
-- ============================================================

-- 1. TABEL CHAPTERS (Babak Utama)
CREATE TABLE IF NOT EXISTS chapters (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  chapter_number  INT NOT NULL UNIQUE,
  title           TEXT NOT NULL,
  description     TEXT,
  is_active       BOOLEAN DEFAULT FALSE,
  created_at      TIMESTAMPTZ DEFAULT now()
);

-- 2. TABEL CHALLENGES (Main Game & Deathmatch per Chapter)
CREATE TABLE IF NOT EXISTS challenges (
  id                  UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  chapter_id          UUID REFERENCES chapters(id) ON DELETE CASCADE,
  challenge_code      TEXT NOT NULL UNIQUE, -- e.g., 'ch1_main', 'ch1_dm', 'ch2_main', 'numerical_odyssey'
  title               TEXT NOT NULL,
  game_type           TEXT DEFAULT 'numeric_keypad' CHECK (game_type IN ('numeric_keypad', 'choice', 'text_code')),
  competition_mode    TEXT DEFAULT 'individual' CHECK (competition_mode IN ('individual', 'team')),
  is_deathmatch       BOOLEAN DEFAULT FALSE,
  max_winners         INT DEFAULT 5,         -- Kuota otomatis lolos (misal Top 5 tercepat)
  answer_key          TEXT,                  -- Kunci jawaban rahasia admin
  status              TEXT DEFAULT 'locked' CHECK (status IN ('locked', 'active', 'ended')),
  created_at          TIMESTAMPTZ DEFAULT now()
);

-- Ensure competition_mode column exists
DO $$ 
BEGIN
  IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='challenges' AND column_name='competition_mode') THEN
    ALTER TABLE challenges ADD COLUMN competition_mode TEXT DEFAULT 'individual' CHECK (competition_mode IN ('individual', 'team'));
  END IF;
END $$;

-- 3. TABEL TEAMS & TEAM MEMBERS (Kelompok / Tim Per Challenge)
CREATE TABLE IF NOT EXISTS teams (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  challenge_id    UUID NOT NULL REFERENCES challenges(id) ON DELETE CASCADE,
  team_name       TEXT NOT NULL,
  created_at      TIMESTAMPTZ DEFAULT now(),
  UNIQUE(challenge_id, team_name)
);

CREATE TABLE IF NOT EXISTS team_members (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  team_id         UUID NOT NULL REFERENCES teams(id) ON DELETE CASCADE,
  participant_id  UUID NOT NULL REFERENCES participants(id) ON DELETE CASCADE,
  UNIQUE(team_id, participant_id)
);

-- 4. TABEL CHALLENGE INVITES (Undangan Peserta Individu Per Challenge)
CREATE TABLE IF NOT EXISTS challenge_invites (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  challenge_id    UUID NOT NULL REFERENCES challenges(id) ON DELETE CASCADE,
  participant_id  UUID NOT NULL REFERENCES participants(id) ON DELETE CASCADE,
  created_at      TIMESTAMPTZ DEFAULT now(),
  UNIQUE(challenge_id, participant_id)
);

-- 5. TABEL SUBMISSIONS CHALLENGE (Jawaban Peserta / Tim Real-time)
CREATE TABLE IF NOT EXISTS challenge_submissions (
  id                  UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  challenge_id        UUID NOT NULL REFERENCES challenges(id) ON DELETE CASCADE,
  participant_id      UUID REFERENCES participants(id) ON DELETE CASCADE,
  team_id             UUID REFERENCES teams(id) ON DELETE CASCADE,
  submitted_answer    TEXT NOT NULL,
  is_correct          BOOLEAN DEFAULT FALSE,
  time_taken_seconds INT DEFAULT 0,
  submitted_at        TIMESTAMPTZ DEFAULT now(),
  rank_position       INT
);

CREATE INDEX IF NOT EXISTS idx_submissions_challenge ON challenge_submissions(challenge_id);

-- Disable RLS for ease of stage management
ALTER TABLE challenges DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS chapters DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS teams DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS team_members DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS challenge_invites DISABLE ROW LEVEL SECURITY;
ALTER TABLE challenge_submissions DISABLE ROW LEVEL SECURITY;

GRANT ALL ON ALL TABLES IN SCHEMA public TO anon, authenticated, postgres, service_role;

-- ──────────────────────────────────────────────────────────
-- RPC FUNCTIONS
-- ──────────────────────────────────────────────────────────

-- A. Ambil Daftar Roster Active (Individu vs Kelompok) Per Challenge
CREATE OR REPLACE FUNCTION get_challenge_roster(p_challenge_id UUID)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_mode TEXT;
  v_result JSON;
BEGIN
  SELECT competition_mode INTO v_mode FROM challenges WHERE id = p_challenge_id;

  IF v_mode = 'team' THEN
    -- Ambil daftar Kelompok/Tim beserta anggotanya
    SELECT json_build_object(
      'mode', 'team',
      'teams', COALESCE(json_agg(
        json_build_object(
          'team_id', t.id,
          'team_name', t.team_name,
          'members', COALESCE((
            SELECT json_agg(json_build_object('id', p.id, 'full_name', p.full_name, 'building', p.building))
            FROM team_members tm
            JOIN participants p ON p.id = tm.participant_id
            WHERE tm.team_id = t.id
          ), '[]'::json)
        ) ORDER BY t.team_name ASC
      ), '[]'::json)
    ) INTO v_result
    FROM teams t
    WHERE t.challenge_id = p_challenge_id;
  ELSE
    -- Mode Individu: Ambil peserta terdaftar yang di-invite (atau seluruh peserta aktif jika belum ada invite khusus)
    SELECT json_build_object(
      'mode', 'individual',
      'participants', COALESCE((
        SELECT json_agg(p ORDER BY p.building ASC, p.full_name ASC)
        FROM (
          SELECT p.id, p.full_name, p.nim, p.building, p.room_number, p.major, p.photo_url, p.status
          FROM participants p
          WHERE (
            EXISTS (SELECT 1 FROM challenge_invites ci WHERE ci.challenge_id = p_challenge_id AND ci.participant_id = p.id)
            OR NOT EXISTS (SELECT 1 FROM challenge_invites ci WHERE ci.challenge_id = p_challenge_id)
          )
          AND p.status IN ('cast_selected', 'advanced', 'deathmatch')
        ) p
      ), '[]'::json)
    ) INTO v_result;
  END IF;

  RETURN COALESCE(v_result, '{"mode":"individual","participants":[]}'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION get_challenge_roster TO anon, public;

-- B. Legacy Active Participant Function
CREATE OR REPLACE FUNCTION get_active_challenge_participants()
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_list JSON;
BEGIN
  SELECT json_agg(p ORDER BY p.building ASC, p.full_name ASC) INTO v_list
  FROM (
    SELECT id, full_name, nim, building, room_number, major, photo_url, status
    FROM participants
    WHERE status IN ('cast_selected', 'advanced', 'deathmatch')
  ) p;

  RETURN COALESCE(v_list, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION get_active_challenge_participants TO anon, public;
