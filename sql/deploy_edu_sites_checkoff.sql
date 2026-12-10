-- Edu sites honor-system checkoff + final confirm webhook.
-- Paste into Supabase SQL editor.

-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeAfUpdateChecklistItem; DailyProgressManager (SingleItemUpdate.ChecklistItem).

-- BaerenEd: Update a single checklist item by label. Sets done for the item.
-- When p_done is true and item was not done, adds item's stars (from DB) to berries_earned and to banked_mins.
-- Requires af_get_stars_to_minutes (af_get_stars_to_minutes.sql). Identifies item by p_item_label (key in checklist_items JSONB).
-- Call: POST /rest/v1/rpc/af_update_tasks_checklist_items with body e.g.
--   {"p_profile": "TE", "p_item_label": "Laundry", "p_done": true}

CREATE OR REPLACE FUNCTION af_update_tasks_checklist_items(
  p_profile text,
  p_item_label text,
  p_done boolean
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  cur jsonb;
  existing jsonb;
  new_item jsonb;
  old_done boolean;
  item_stars int;
  add_berries int := 0;
  add_mins int := 0;
BEGIN
  SELECT COALESCE(checklist_items, '{}'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;
  existing := cur->p_item_label;
  old_done := COALESCE((existing->>'done')::boolean, false);

  -- Edu-site checkoff is honor-system: kids may mark done before the scraper runs.
  -- Final confirm calls af_confirm_edu_sites_all_done → FamilyChecker scrape.

  new_item := COALESCE(existing, '{}'::jsonb) || jsonb_build_object('done', p_done);

  IF p_done AND NOT old_done THEN
    item_stars := COALESCE((new_item->>'stars')::int, 0);
    IF item_stars > 0 THEN
      add_berries := item_stars;
      add_mins := af_get_stars_to_minutes(item_stars);
    END IF;
  END IF;

  UPDATE user_data
  SET
    checklist_items = jsonb_set(cur, ARRAY[p_item_label], new_item, true),
    berries_earned = COALESCE(berries_earned, 0) + add_berries,
    banked_mins = COALESCE(banked_mins, 0) + add_mins,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;

  IF p_done AND NOT old_done THEN
    PERFORM af_maybe_advance_spelling_pools(p_profile);
    PERFORM af_maybe_record_collector_card_day(p_profile);
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_checklist_items(text, text, boolean) TO authenticated, service_role;

-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpdateTaskCompletion.
--   app/src/main/java/com/talq2me/baerened/DailyProgressManager.kt  -  markTaskCompletedWithName.
--
-- Deploy: DROP legacy `af_update_task_completion(text,text,int,int,int,int)` below if it still exists (PostgREST
-- mismatch / unknown-arg errors). Clients should send `p_section_id` as a JSON **string** (e.g. "optional"), never
-- JSON null, so Postgres binds it as text.
--
-- BaerenEd: Unified completion RPC for dumb UI (invoke only on Supabase; SQL is maintained in this repo).
-- Routes to required / practice / bonus updaters and returns earned stars from DB rules. NO FALLBACKS:
-- this RPC calls the canonical functions only; if one is missing the call fails so the bug is visible.
-- Practice (optional): calls af_update_tasks_practice (increments counters, toggles "completed" when the full set is done; see that function).
--
-- PostgREST: if more than ONE overload exists, resolution often fails → 404 or "could not choose best candidate".
-- CREATE OR REPLACE only replaces ONE signature at a time, so orphans must be dropped explicitly.
DO $$
DECLARE
  r RECORD;
BEGIN
  FOR r IN (
    SELECT p.oid
    FROM pg_proc p
    JOIN pg_namespace n ON n.oid = p.pronamespace
    WHERE n.nspname = 'public'
      AND p.proname = 'af_update_task_completion'
  ) LOOP
    EXECUTE format('DROP FUNCTION IF EXISTS %s CASCADE', r.oid::regprocedure);
  END LOOP;
END $$;

CREATE OR REPLACE FUNCTION af_update_task_completion(
  p_profile text,
  p_task_title text,
  p_section_id text DEFAULT NULL,
  p_stars int DEFAULT NULL,
  p_correct int DEFAULT NULL,
  p_incorrect int DEFAULT NULL,
  p_questions_answered int DEFAULT NULL
)
RETURNS int
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  normalized_section text;
  required_old_status text;
  required_db_stars int;
  earned_stars int := 0;
BEGIN
  normalized_section := COALESCE(NULLIF(trim(lower(p_section_id)), ''), 'optional');

  IF normalized_section = 'required' THEN
    SELECT (required_tasks->p_task_title->>'status'),
           COALESCE((required_tasks->p_task_title->>'stars')::int, 0)
      INTO required_old_status, required_db_stars
      FROM user_data
      WHERE profile = p_profile;

    -- Edu-site checkoff is honor-system (scraper runs after af_confirm_edu_sites_all_done).

    PERFORM af_update_tasks_required(
      p_profile,
      p_task_title,
      'complete',
      p_correct,
      p_incorrect,
      p_questions_answered
    );

    IF COALESCE(required_old_status, 'incomplete') <> 'complete' THEN
      earned_stars := COALESCE(p_stars, required_db_stars, 0);
    END IF;
  ELSIF normalized_section = 'bonus' THEN
    PERFORM af_update_tasks_bonus(
      p_profile,
      p_task_title,
      NULL,
      p_stars,
      p_correct,
      p_incorrect,
      p_questions_answered
    );
    earned_stars := GREATEST(COALESCE(p_stars, 0), 0);
  ELSE
    PERFORM af_update_tasks_practice(
      p_profile,
      p_task_title,
      NULL,
      p_stars,
      p_correct,
      p_incorrect,
      p_questions_answered
    );
    earned_stars := GREATEST(COALESCE(p_stars, 0), 0);
  END IF;

  IF normalized_section = 'required' THEN
    PERFORM af_maybe_advance_spelling_pools(p_profile);
    PERFORM af_maybe_record_collector_card_day(p_profile);
  END IF;

  RETURN earned_stars;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_task_completion(text, text, text, int, int, int, int) TO authenticated, service_role;

-- Kid edu-sites checkoff dialog.
-- Lists every visible-today assignment with verify_kind, plus done state and webhook status.
-- One row per title (checklist preferred over required). Includes url for optional Open.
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
        'title', x.title,
        'is_checklist', x.is_checklist,
        'section', CASE WHEN x.is_checklist THEN 'checklist' ELSE 'required' END,
        'verify_kind', x.verify_kind,
        'url', x.url,
        'done', x.done,
        'berry_value', x.berry_value
      )
      ORDER BY x.title
    ),
    '[]'::jsonb
  )
  INTO v_sites
  FROM (
    SELECT DISTINCT ON (t.task_name)
      t.task_name AS title,
      t.is_checklist,
      wa.verify_kind,
      NULLIF(btrim(wa.url), '') AS url,
      lower(t.completion_status) IN ('complete', 'done') AS done,
      COALESCE(t.berry_value, 0) AS berry_value
    FROM af_get_tasks_required(v_profile) AS t
    INNER JOIN web_assignments wa
      ON wa.profile = v_profile
     AND wa.title = t.task_name
     AND wa.section = CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END
     AND wa.enabled
     AND btrim(COALESCE(wa.verify_kind, '')) <> ''
    ORDER BY t.task_name, t.is_checklist DESC
  ) x;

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

-- Kid finished checking off today's edu sites → one FamilyChecker webhook.
-- Call site: af_confirm_edu_sites_all_done after the final "Are you sure?" confirm.
-- Body: {"profile":"BM","date":"YYYY-MM-DD","kind":"edu_site_check","push_aura":true}
-- Vault: edu_site_checker_webhook_bearer (token only, no "Bearer " prefix).

CREATE OR REPLACE FUNCTION af_maybe_enqueue_edu_site_checker(p_profile text)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_date date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  v_day text;
  v_checkoff jsonb;
  v_token text;
  v_body text;
  v_claimed int;
  v_status int;
  v_send_count int;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RETURN;
  END IF;

  v_checkoff := af_get_edu_sites_checkoff(v_profile);
  IF COALESCE((v_checkoff->>'total')::int, 0) < 1 THEN
    RETURN;
  END IF;
  IF NOT COALESCE((v_checkoff->>'all_checked')::boolean, false) THEN
    RETURN;
  END IF;

  INSERT INTO edu_site_checker_runs (profile, check_date, status, webhook_sent, webhook_send_count)
  VALUES (v_profile, v_date, 'incomplete', false, 0)
  ON CONFLICT (profile, check_date) DO NOTHING;

  SELECT webhook_send_count INTO v_send_count
  FROM edu_site_checker_runs
  WHERE profile = v_profile
    AND check_date = v_date;

  IF COALESCE(v_send_count, 0) >= 2 THEN
    RETURN;
  END IF;

  IF EXISTS (
    SELECT 1
    FROM edu_site_checker_runs
    WHERE profile = v_profile
      AND check_date = v_date
      AND status = 'complete'
  ) THEN
    RETURN;
  END IF;

  SELECT decrypted_secret INTO v_token
  FROM vault.decrypted_secrets
  WHERE name IN ('edu_site_checker_webhook_bearer', 'EduSiteChecker Bot Webhook')
  ORDER BY CASE name
    WHEN 'edu_site_checker_webhook_bearer' THEN 0
    ELSE 1
  END
  LIMIT 1;

  IF v_token IS NULL OR btrim(v_token) = '' THEN
    RAISE WARNING 'Edu site bearer not configured in Vault (edu_site_checker_webhook_bearer or EduSiteChecker Bot Webhook)';
    RETURN;
  END IF;

  UPDATE edu_site_checker_runs
  SET
    webhook_sent = true,
    webhook_sent_at = (NOW() AT TIME ZONE 'America/Toronto'),
    webhook_send_count = webhook_send_count + 1
  WHERE profile = v_profile
    AND check_date = v_date
    AND webhook_send_count < 2
    AND status IS DISTINCT FROM 'complete';

  GET DIAGNOSTICS v_claimed = ROW_COUNT;
  IF v_claimed = 0 THEN
    RETURN;
  END IF;

  v_day := to_char(v_date, 'YYYY-MM-DD');
  v_body := jsonb_build_object(
    'profile', v_profile,
    'date', v_day,
    'kind', 'edu_site_check',
    'push_aura', true
  )::text;

  BEGIN
    SELECT r.status INTO v_status
    FROM extensions.http((
      'POST',
      'https://api2.cursor.sh/automations/webhook/f84fbceb-3b8e-5598-a447-b64fc0313ddc',
      ARRAY[
        extensions.http_header('Authorization', 'Bearer ' || btrim(v_token)),
        extensions.http_header('Content-Type', 'application/json')
      ]::extensions.http_header[],
      'application/json',
      v_body
    )::extensions.http_request) r;
  EXCEPTION WHEN OTHERS THEN
    UPDATE edu_site_checker_runs
    SET
      webhook_sent = false,
      webhook_sent_at = NULL,
      webhook_send_count = GREATEST(webhook_send_count - 1, 0)
    WHERE profile = v_profile
      AND check_date = v_date
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'EduSiteChecker webhook request failed: %', SQLERRM;
    RETURN;
  END;

  IF v_status IS NULL OR v_status < 200 OR v_status >= 300 THEN
    UPDATE edu_site_checker_runs
    SET
      webhook_sent = false,
      webhook_sent_at = NULL,
      webhook_send_count = GREATEST(webhook_send_count - 1, 0)
    WHERE profile = v_profile
      AND check_date = v_date
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'EduSiteChecker webhook returned status %', COALESCE(v_status, -1);
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_maybe_enqueue_edu_site_checker(text) TO authenticated, service_role;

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
