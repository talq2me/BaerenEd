-- Final kid confirm after all edu sites are checked off.
-- Shows "Are you sure…?" in the app, then calls this once.
-- Enqueues one FamilyChecker edu_site_check webhook for that profile.
-- Returns the checkoff snapshot plus enqueued true/false.

CREATE OR REPLACE FUNCTION af_confirm_edu_sites_all_done(p_profile text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_before jsonb;
  v_after_count int;
  v_before_count int;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  v_before := af_get_edu_sites_checkoff(v_profile);

  IF COALESCE((v_before->>'total')::int, 0) < 1 THEN
    RAISE EXCEPTION 'No edu sites are scheduled today';
  END IF;

  IF NOT COALESCE((v_before->>'all_checked')::boolean, false) THEN
    RAISE EXCEPTION 'Check off every edu site before confirming';
  END IF;

  IF COALESCE((v_before->>'webhook_send_count')::int, 0) >= 2 THEN
    RAISE EXCEPTION 'Edu site check was already sent twice today';
  END IF;

  IF COALESCE(v_before->>'run_status', '') = 'complete' THEN
    RETURN v_before || jsonb_build_object('enqueued', false, 'already_complete', true);
  END IF;

  v_before_count := COALESCE((v_before->>'webhook_send_count')::int, 0);
  PERFORM af_maybe_enqueue_edu_site_checker(v_profile);

  SELECT COALESCE(webhook_send_count, 0) INTO v_after_count
  FROM edu_site_checker_runs
  WHERE profile = v_profile
    AND check_date = (NOW() AT TIME ZONE 'America/Toronto')::date;

  RETURN af_get_edu_sites_checkoff(v_profile)
    || jsonb_build_object(
      'enqueued', COALESCE(v_after_count, 0) > v_before_count
    );
END;
$$;

GRANT EXECUTE ON FUNCTION af_confirm_edu_sites_all_done(text) TO authenticated, service_role;
