-- Kid edu-sites checkoff dialog.
-- Lists every visible-today assignment with verify_kind, plus done state and webhook status.
-- Call: {"p_profile":"BM"}

CREATE OR REPLACE FUNCTION af_get_edu_sites_checkoff(p_profile text)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_date date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  v_sites jsonb;
  v_total int;
  v_done int;
  v_webhook_sent boolean := false;
  v_webhook_count int := 0;
  v_run_status text := NULL;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  SELECT COALESCE(
    jsonb_agg(
      jsonb_build_object(
        'title', t.task_name,
        'is_checklist', t.is_checklist,
        'section', CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END,
        'verify_kind', wa.verify_kind,
        'done', lower(t.completion_status) IN ('complete', 'done'),
        'berry_value', COALESCE(t.berry_value, 0)
      )
      ORDER BY t.is_checklist, t.task_name
    ),
    '[]'::jsonb
  )
  INTO v_sites
  FROM af_get_tasks_required(v_profile) AS t
  INNER JOIN web_assignments wa
    ON wa.profile = v_profile
   AND wa.title = t.task_name
   AND wa.section = CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END
   AND wa.enabled
   AND btrim(COALESCE(wa.verify_kind, '')) <> '';

  v_total := jsonb_array_length(v_sites);
  SELECT count(*)::int INTO v_done
  FROM jsonb_array_elements(v_sites) s
  WHERE COALESCE((s.value->>'done')::boolean, false);

  SELECT r.webhook_sent, COALESCE(r.webhook_send_count, 0), r.status
    INTO v_webhook_sent, v_webhook_count, v_run_status
  FROM edu_site_checker_runs r
  WHERE r.profile = v_profile
    AND r.check_date = v_date;

  RETURN jsonb_build_object(
    'profile', v_profile,
    'date', to_char(v_date, 'YYYY-MM-DD'),
    'sites', v_sites,
    'total', v_total,
    'done_count', COALESCE(v_done, 0),
    'all_checked', v_total > 0 AND COALESCE(v_done, 0) = v_total,
    'webhook_sent', COALESCE(v_webhook_sent, false),
    'webhook_send_count', COALESCE(v_webhook_count, 0),
    'run_status', v_run_status,
    'can_confirm', v_total > 0
      AND COALESCE(v_done, 0) = v_total
      AND COALESCE(v_webhook_count, 0) < 2
      AND COALESCE(v_run_status, '') IS DISTINCT FROM 'complete'
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_get_edu_sites_checkoff(text) TO authenticated, service_role;
