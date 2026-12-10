-- Call site: map.html required and practice lists.
-- Today's visible assignments for one profile.
-- Checklist rows without verify_kind stay on the required map as tap-to-check.
-- Edu-site rows (verify_kind set) live only on Edu Sites — not duplicated here.

CREATE OR REPLACE FUNCTION af_web_list_tasks(p_profile text)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_today text;
  v_rows jsonb;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  v_today := (ARRAY['sun','mon','tue','wed','thu','fri','sat'])[
    extract(dow FROM (NOW() AT TIME ZONE 'America/Toronto'))::int + 1
  ];

  SELECT COALESCE(jsonb_agg(item ORDER BY section_order, sort_order), '[]'::jsonb)
  INTO v_rows
  FROM (
    SELECT
      CASE a.section
        WHEN 'required' THEN 1
        WHEN 'optional' THEN 2
        WHEN 'bonus' THEN 3
        ELSE 4
      END AS section_order,
      a.sort_order,
      jsonb_build_object(
        'section', a.section,
        'title', a.title,
        'launch', a.launch,
        'stars', a.stars,
        'url', a.url,
        'webGame', a.web_game,
        'totalQuestions', a.total_questions,
        'chromePage', a.chrome_page,
        'videoSequence', a.video_sequence,
        'video', a.video
      ) AS item
    FROM web_assignments a
    WHERE a.profile = v_profile
      AND a.enabled
      AND a.section <> 'checklist'
      AND btrim(COALESCE(a.verify_kind, '')) = ''
      AND (
        a.display_days IS NULL
        OR btrim(a.display_days) = ''
        OR position(v_today IN lower(a.display_days)) > 0
      )
    UNION ALL
    SELECT
      1 AS section_order,
      a.sort_order,
      jsonb_build_object(
        'section', 'checklist',
        'title', a.title,
        'launch', 'checklist_' || a.title,
        'stars', a.stars,
        'checklist', true
      ) AS item
    FROM web_assignments a
    WHERE a.profile = v_profile
      AND a.enabled
      AND a.section = 'checklist'
      AND btrim(COALESCE(a.verify_kind, '')) = ''
      AND (
        a.display_days IS NULL
        OR btrim(a.display_days) = ''
        OR position(v_today IN lower(a.display_days)) > 0
      )
  ) listed;

  RETURN COALESCE(v_rows, '[]'::jsonb);
END;
$$;

GRANT EXECUTE ON FUNCTION af_web_list_tasks(text) TO anon, authenticated, service_role;
