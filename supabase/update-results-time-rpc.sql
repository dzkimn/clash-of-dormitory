-- ============================================================
-- RPC FUNCTION UPDATE: GET ADMIN RESULTS DATA WITH DURATION_SECONDS
-- Run this in Supabase SQL Editor
-- ============================================================

CREATE OR REPLACE FUNCTION get_admin_results_data()
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_results JSON;
BEGIN
  SELECT json_agg(r ORDER BY r.score_total DESC, r.duration_seconds ASC NULLS LAST) INTO v_results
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
      COALESCE(
        es.duration_seconds, 
        CASE 
          WHEN es.submitted_at IS NOT NULL AND es.started_at IS NOT NULL 
          THEN EXTRACT(EPOCH FROM (es.submitted_at - es.started_at))::int 
          ELSE 0 
        END
      ) AS duration_seconds,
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
    LEFT JOIN exam_sessions es ON es.id = res.session_id
  ) r;

  RETURN COALESCE(v_results, '[]'::json);
END;
$$;

GRANT EXECUTE ON FUNCTION get_admin_results_data TO anon;
GRANT EXECUTE ON FUNCTION get_admin_results_data TO public;
