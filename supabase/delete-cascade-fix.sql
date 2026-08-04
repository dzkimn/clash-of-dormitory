-- ============================================================
-- CASCADE DELETE FIX FOR QUESTIONS & SUB-GROUPS
-- Run this in Supabase SQL Editor
-- ============================================================

-- 1. Update Foreign Key Constraint in answers table to ON DELETE CASCADE
ALTER TABLE IF EXISTS answers 
  DROP CONSTRAINT IF EXISTS answers_question_id_fkey,
  ADD CONSTRAINT answers_question_id_fkey 
    FOREIGN KEY (question_id) 
    REFERENCES questions(id) 
    ON DELETE CASCADE;

-- 2. RPC Function: Delete Sub-Group Cascade
CREATE OR REPLACE FUNCTION delete_subgroup_cascade(p_group_name TEXT)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_count INT := 0;
BEGIN
  -- Hapus jawaban yang merujuk ke soal-soal di sub-grup ini
  DELETE FROM answers 
  WHERE question_id IN (
    SELECT id FROM questions WHERE group_name = p_group_name
  );

  -- Hapus soal-soal dalam sub-grup ini
  DELETE FROM questions WHERE group_name = p_group_name;
  GET DIAGNOSTICS v_count = ROW_COUNT;

  RETURN json_build_object(
    'success', true,
    'deleted_count', v_count,
    'group_name', p_group_name
  );
END;
$$;

-- 3. RPC Function: Delete Single Question Cascade
CREATE OR REPLACE FUNCTION delete_question_cascade(p_question_id UUID)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  -- Hapus jawaban yang merujuk ke soal ini
  DELETE FROM answers WHERE question_id = p_question_id;

  -- Hapus soal
  DELETE FROM questions WHERE id = p_question_id;

  RETURN json_build_object(
    'success', true,
    'question_id', p_question_id
  );
END;
$$;
