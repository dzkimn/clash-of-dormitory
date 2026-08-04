-- ============================================================
-- FIX ROW LEVEL SECURITY (RLS) POLICIES & RPC FOR SEASON 3
-- Run this in Supabase SQL Editor
-- ============================================================

-- 1. DISABLE RLS ON ALL SEASON 3 TABLES
ALTER TABLE IF EXISTS challenges DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS challenge_submissions DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS chapters DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS teams DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS team_members DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS challenge_invites DISABLE ROW LEVEL SECURITY;

-- 2. GRANT ALL PRIVILEGES TO PUBLIC AND ANON ROLES
GRANT ALL ON TABLE challenges TO anon, authenticated, postgres, service_role;
GRANT ALL ON TABLE challenge_submissions TO anon, authenticated, postgres, service_role;
GRANT ALL ON TABLE chapters TO anon, authenticated, postgres, service_role;
GRANT ALL ON TABLE teams TO anon, authenticated, postgres, service_role;
GRANT ALL ON TABLE team_members TO anon, authenticated, postgres, service_role;
GRANT ALL ON TABLE challenge_invites TO anon, authenticated, postgres, service_role;

-- 3. SECURITY DEFINER RPC TO BYPASS RLS WHEN SAVING CHALLENGE
CREATE OR REPLACE FUNCTION save_challenge_admin(
  p_id UUID DEFAULT NULL,
  p_code TEXT DEFAULT 'ch_code',
  p_title TEXT DEFAULT 'Challenge Title',
  p_game_type TEXT DEFAULT 'numeric_keypad',
  p_answer_key TEXT DEFAULT '24',
  p_max_winners INT DEFAULT 5,
  p_is_dm BOOLEAN DEFAULT FALSE,
  p_comp_mode TEXT DEFAULT 'individual'
)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_id UUID;
BEGIN
  IF p_id IS NOT NULL THEN
    UPDATE challenges
    SET challenge_code = p_code,
        title = p_title,
        game_type = p_game_type,
        answer_key = p_answer_key,
        max_winners = p_max_winners,
        is_deathmatch = p_is_dm,
        competition_mode = p_comp_mode
    WHERE id = p_id;
    v_id := p_id;
  ELSE
    INSERT INTO challenges (challenge_code, title, game_type, answer_key, max_winners, is_deathmatch, competition_mode, status)
    VALUES (p_code, p_title, p_game_type, p_answer_key, p_max_winners, p_is_dm, p_comp_mode, 'active')
    ON CONFLICT (challenge_code) DO UPDATE
    SET title = EXCLUDED.title,
        answer_key = EXCLUDED.answer_key,
        max_winners = EXCLUDED.max_winners
    RETURNING id INTO v_id;
  END IF;

  RETURN json_build_object('success', true, 'id', v_id);
END;
$$;

GRANT EXECUTE ON FUNCTION save_challenge_admin TO anon, public;
