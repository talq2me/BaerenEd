-- Toggle one edu-site checkoff row (required or checklist) without the old scraper goal gate.
-- Prefer checklist when the same title exists in both sections.
-- Call: {"p_profile":"BM","p_title":"Rallye","p_done":true}
-- Optional: {"p_is_checklist":true}

DROP FUNCTION IF EXISTS af_set_edu_site_checkoff(text, text, boolean);

CREATE OR REPLACE FUNCTION af_set_edu_site_checkoff(
  p_profile text,
  p_title text,
  p_done boolean,
  p_is_checklist boolean DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_title text := btrim(COALESCE(p_title, ''));
  v_is_checklist boolean;
  v_section text;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_title = '' THEN
    RAISE EXCEPTION 'Missing title';
  END IF;

  SELECT t.is_checklist,
         CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END
    INTO v_is_checklist, v_section
  FROM af_get_tasks_required(v_profile) AS t
  INNER JOIN web_assignments wa
    ON wa.profile = v_profile
   AND wa.title = t.task_name
   AND wa.section = CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END
   AND wa.enabled
   AND btrim(COALESCE(wa.verify_kind, '')) <> ''
  WHERE t.task_name = v_title
    AND (p_is_checklist IS NULL OR t.is_checklist = p_is_checklist)
  ORDER BY t.is_checklist DESC
  LIMIT 1;

  IF v_section IS NULL THEN
    RAISE EXCEPTION 'Not an edu site for today: %', v_title;
  END IF;

  IF v_is_checklist THEN
    PERFORM af_update_tasks_checklist_items(v_profile, v_title, COALESCE(p_done, false));
  ELSIF COALESCE(p_done, false) THEN
    PERFORM af_update_task_completion(v_profile, v_title, 'required', NULL, NULL, NULL, NULL);
  ELSE
    PERFORM af_update_tasks_required(v_profile, v_title, 'incomplete', NULL, NULL, NULL);
  END IF;

  RETURN af_get_edu_sites_checkoff(v_profile);
END;
$$;

GRANT EXECUTE ON FUNCTION af_set_edu_site_checkoff(text, text, boolean, boolean) TO authenticated, service_role;
