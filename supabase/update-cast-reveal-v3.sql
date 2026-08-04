-- ============================================================
-- CLASH OF DORMITORY SEASON 3 — CAST REVEAL LOGIC (TOP 4 GLOBAL KEEP)
-- Aturan Resmi: 4 Peringkat Teratas Global (Top 4 Global) di-KEEP
-- (dikecualikan dari reveal gedung karena lolos otomatis ke Top 4),
-- dan Cast Reveal Gedung akan mencari 4 besar di bawah Top 4 Global
-- yang berasal dari gedung tersebut.
-- Jalankan di Supabase Dashboard → SQL Editor → Run
-- ============================================================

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
    -- KECUALIKAN 4 Peringkat Teratas Global (Top 4 Global)
    AND res.participant_id NOT IN (
      SELECT participant_id
      FROM results
      ORDER BY score_total DESC
      LIMIT 4
    )
    ORDER BY res.score_total DESC
    LIMIT 4
  ) r;

  RETURN COALESCE(v_results, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION get_cast_reveal TO anon;
GRANT EXECUTE ON FUNCTION get_cast_reveal TO public;
