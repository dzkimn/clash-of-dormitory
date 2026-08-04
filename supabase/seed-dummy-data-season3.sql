-- ============================================================
-- DUMMY DATA GENERATOR FOR CLASH OF DORMITORY SEASON 3
-- Run this in Supabase SQL Editor
-- ============================================================

-- 1. DUMMY PARTICIPANTS ACROSS BUILDINGS & STATUSES
INSERT INTO participants (full_name, nim, building, room_number, major, email, token, status)
VALUES
  -- Gedung 1
  ('Axel Giovanni', '13521001', 'Gedung 1', '101', 'Teknik Informatika', 'axel@cod.ac.id', 'COD-G1-AXEL-001', 'cast_selected'),
  ('Sandy Kristian', '13521002', 'Gedung 1', '102', 'Ilmu Komputer', 'sandy@cod.ac.id', 'COD-G1-SNDY-002', 'advanced'),
  
  -- Gedung 2
  ('Shakira Amirah', '13021003', 'Gedung 2', '201', 'Kedokteran Umum', 'shakira@cod.ac.id', 'COD-G2-SHAK-003', 'advanced'),
  ('Xaviera Putri', '13021004', 'Gedung 2', '202', 'Kedokteran Gigi', 'xaviera@cod.ac.id', 'COD-G2-XAVI-004', 'cast_selected'),

  -- Gedung 3
  ('Maxwell Salvador', '13221005', 'Gedung 3', '301', 'Teknik Elektro', 'maxwell@cod.ac.id', 'COD-G3-MAXW-005', 'deathmatch'),
  ('Kadit Arifin', '13221006', 'Gedung 3', '302', 'Teknik Mesin', 'kadit@cod.ac.id', 'COD-G3-KADT-006', 'eliminated'),

  -- Gedung 4
  ('Kevin Lius', '13421007', 'Gedung 4', '401', 'Biologi Molekuler', 'kevin@cod.ac.id', 'COD-G4-KEVN-007', 'advanced'),
  ('Nabil Ervito', '13421008', 'Gedung 4', '402', 'Farmasi', 'nabil@cod.ac.id', 'COD-G4-NABL-008', 'cast_selected'),

  -- Gedung 5
  ('Clara Monifa', '13621009', 'Gedung 5', '501', 'Matematika Murni', 'clara@cod.ac.id', 'COD-G5-CLAR-009', 'advanced'),
  ('Hanif Rabbani', '13621010', 'Gedung 5', '502', 'Fisika Teori', 'hanif@cod.ac.id', 'COD-G5-HANF-010', 'deathmatch'),

  -- Gedung 6
  ('Jessica Margareth', '13821011', 'Gedung 6', '601', 'Kimia Industri', 'jessica@cod.ac.id', 'COD-G6-JESS-011', 'cast_selected'),
  ('Kenjiro Wong', '13821012', 'Gedung 6', '602', 'Teknik Kimia', 'kenjiro@cod.ac.id', 'COD-G6-KENJ-012', 'eliminated'),

  -- Gedung 7
  ('Davit Prasetyo', '14021013', 'Gedung 7', '701', 'Statistika', 'davit@cod.ac.id', 'COD-G7-DVT-013', 'advanced'),
  ('Olivia Wijaya', '14021014', 'Gedung 7', '702', 'Sistem Informasi', 'olivia@cod.ac.id', 'COD-G7-OLV-014', 'cast_selected'),

  -- Gedung 8
  ('Barra Pratama', '14221015', 'Gedung 8', '801', 'Astronomi', 'barra@cod.ac.id', 'COD-G8-BAR-015', 'registered'),
  ('Nadine Safira', '14221016', 'Gedung 8', '802', 'Geofisika', 'nadine@cod.ac.id', 'COD-G8-NAD-016', 'registered')

ON CONFLICT (nim) DO UPDATE 
SET status = EXCLUDED.status;

-- 2. ENSURE CHALLENGE HAS ENTRY
INSERT INTO challenges (challenge_code, title, game_type, answer_key, max_winners, is_deathmatch, status)
VALUES ('numerical_odyssey', 'Numerical Odyssey', 'numeric_keypad', '24', 5, false, 'active')
ON CONFLICT (challenge_code) DO NOTHING;

-- 3. DUMMY SUBMISSIONS FOR NUMERICAL ODYSSEY (TO TEST LEADERBOARD & BRACKET PROCESSOR)
INSERT INTO challenge_submissions (challenge_id, participant_id, submitted_answer, is_correct, time_taken_seconds)
SELECT 
  c.id,
  p.id,
  '(6*4) = 24',
  TRUE,
  CASE p.full_name
    WHEN 'Sandy Kristian' THEN 12
    WHEN 'Shakira Amirah' THEN 15
    WHEN 'Kevin Lius' THEN 18
    WHEN 'Clara Monifa' THEN 22
    WHEN 'Davit Prasetyo' THEN 28
    WHEN 'Axel Giovanni' THEN 35
    WHEN 'Xaviera Putri' THEN 42
    WHEN 'Nabil Ervito' THEN 50
    ELSE 60
  END
FROM challenges c
CROSS JOIN participants p
WHERE c.challenge_code = 'numerical_odyssey'
  AND p.status IN ('cast_selected', 'advanced', 'deathmatch')
ON CONFLICT (challenge_id, participant_id) DO NOTHING;
