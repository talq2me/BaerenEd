-- =============================================================================
-- BaerenEd: Deploy all RPC/functions (drop + create)
-- Generated from individual sql/af_*.sql files (see regen_deploy_all_functions.ps1).
-- =============================================================================

-- Drop existing function signatures first
DROP FUNCTION IF EXISTS af_catalog_as_config(text);
DROP FUNCTION IF EXISTS af_confirm_edu_site_check_batch(text, jsonb, boolean);
DROP FUNCTION IF EXISTS af_confirm_edu_site_check_item(text, text, boolean, boolean, text);
DROP FUNCTION IF EXISTS af_confirm_edu_sites_all_done(text);
DROP FUNCTION IF EXISTS af_daily_reset(text);
DROP FUNCTION IF EXISTS af_delete_behavior_log(bigint);
DROP FUNCTION IF EXISTS af_delete_image_upload_by_id(bigint);
DROP FUNCTION IF EXISTS af_delete_image_uploads_ilike(text, text);
DROP FUNCTION IF EXISTS af_edu_site_extract_metrics(text, jsonb, jsonb, text);
DROP FUNCTION IF EXISTS af_edu_site_goal_met_today(text, text);
DROP FUNCTION IF EXISTS af_edu_site_resolve_goal_params(text, jsonb);
DROP FUNCTION IF EXISTS af_enqueue_reading_audio_review(text, text, date);
DROP FUNCTION IF EXISTS af_enqueue_spelling_jumble_review(text, text, date);
DROP FUNCTION IF EXISTS af_enqueue_spelling_ocr_review(text, text, date, int);
DROP FUNCTION IF EXISTS af_enqueue_spelling_paper_review(text, text, date, int);
DROP FUNCTION IF EXISTS af_enqueue_spelling_xtra_review(text, text, date, int);
DROP FUNCTION IF EXISTS af_eval_edu_site_goal(text, text, date);
DROP FUNCTION IF EXISTS af_get_battle_hub_counts(text);
DROP FUNCTION IF EXISTS af_get_behavior_log(text, timestamp, timestamp);
DROP FUNCTION IF EXISTS af_get_current_required_tasks(text);
DROP FUNCTION IF EXISTS af_get_device_row(text);
DROP FUNCTION IF EXISTS af_get_edu_sites_checkoff(text);
DROP FUNCTION IF EXISTS af_get_image_upload_id(text, text);
DROP FUNCTION IF EXISTS af_get_or_unlock_daily_prize(text);
DROP FUNCTION IF EXISTS af_get_required_progress_today(text);
DROP FUNCTION IF EXISTS af_get_reward_time_state(text);
DROP FUNCTION IF EXISTS af_get_settings_last_updated();
DROP FUNCTION IF EXISTS af_get_settings_row();
DROP FUNCTION IF EXISTS af_get_spelling_typing(text, date);
DROP FUNCTION IF EXISTS af_get_spelling_xtra_status(text, text, date);
DROP FUNCTION IF EXISTS af_get_stars_to_minutes(int);
DROP FUNCTION IF EXISTS af_get_tasks_bonus(text);
DROP FUNCTION IF EXISTS af_get_tasks_photo_chores(text);
DROP FUNCTION IF EXISTS af_get_tasks_practice(text);
DROP FUNCTION IF EXISTS af_get_tasks_required(text);
DROP FUNCTION IF EXISTS af_get_user_data(text);
DROP FUNCTION IF EXISTS af_get_user_last_reset(text);
DROP FUNCTION IF EXISTS af_get_user_last_updated(text);
DROP FUNCTION IF EXISTS af_grant_chore_reward(text, text, numeric);
DROP FUNCTION IF EXISTS af_insert_user_data_profile(text);
DROP FUNCTION IF EXISTS af_lesson_content_key(text, text, text);
DROP FUNCTION IF EXISTS af_list_edu_site_check_tasks(text, date);
DROP FUNCTION IF EXISTS af_list_reward_spinner();
DROP FUNCTION IF EXISTS af_list_unscored_reading(text, text, date);
DROP FUNCTION IF EXISTS af_list_unverified_spelling(text, text, date, text);
DROP FUNCTION IF EXISTS af_log_behavior(text, text, text);
DROP FUNCTION IF EXISTS af_mark_lesson_passed(text, text, text);
DROP FUNCTION IF EXISTS af_mark_spelling_xtra_complete(text, text, date);
DROP FUNCTION IF EXISTS af_maybe_advance_spelling_pools(text);
DROP FUNCTION IF EXISTS af_maybe_complete_edu_site_checker_run(text);
DROP FUNCTION IF EXISTS af_maybe_enqueue_edu_site_checker(text);
DROP FUNCTION IF EXISTS af_maybe_record_collector_card_day(text);
DROP FUNCTION IF EXISTS af_mental_math_best(text);
DROP FUNCTION IF EXISTS af_mental_math_history(text, int);
DROP FUNCTION IF EXISTS af_mental_math_save(text, text, timestamptz, int, jsonb, boolean);
DROP FUNCTION IF EXISTS af_parent_override_edu_site_goal(text, text, boolean);
DROP FUNCTION IF EXISTS af_payout_collector_cards(text, int);
DROP FUNCTION IF EXISTS af_push_profile_config_to_github(text, jsonb, text, jsonb);
DROP FUNCTION IF EXISTS af_reading_language(text);
DROP FUNCTION IF EXISTS af_reading_passages_today(text, text, int);
DROP FUNCTION IF EXISTS af_reading_word_list(text);
DROP FUNCTION IF EXISTS af_resend_chore_photo(text, text);
DROP FUNCTION IF EXISTS af_reward_time_add(TEXT, INTEGER);
DROP FUNCTION IF EXISTS af_reward_time_expire(TEXT, BOOLEAN);
DROP FUNCTION IF EXISTS af_reward_time_pause(TEXT);
DROP FUNCTION IF EXISTS af_reward_time_use(TEXT);
DROP FUNCTION IF EXISTS af_score_reading_audio(jsonb);
DROP FUNCTION IF EXISTS af_score_spelling_jumble(text, text, date, text[], boolean, jsonb);
DROP FUNCTION IF EXISTS af_score_spelling_photos(jsonb);
DROP FUNCTION IF EXISTS af_set_edu_site_checkoff(text, text, boolean);
DROP FUNCTION IF EXISTS af_set_edu_site_checkoff(text, text, boolean, boolean);
DROP FUNCTION IF EXISTS af_set_spelling_xtra_words(text, text, date, text[]);
DROP FUNCTION IF EXISTS af_story_read_assigned_today(text, date, int);
DROP FUNCTION IF EXISTS af_update_behavior_log_time(bigint, timestamp);
DROP FUNCTION IF EXISTS af_update_berries_banked(text, int, int);
DROP FUNCTION IF EXISTS af_update_game_index(text, text, int);
DROP FUNCTION IF EXISTS af_update_pokemon_unlocked(text, int);
DROP FUNCTION IF EXISTS af_update_task_completion(text, text, text, int, int, int, int);
DROP FUNCTION IF EXISTS af_update_tasks_bonus(text, text, int, int, int, int, int);
DROP FUNCTION IF EXISTS af_update_tasks_checklist_items(text, text, boolean);
DROP FUNCTION IF EXISTS af_update_tasks_chores(text, int, boolean);
DROP FUNCTION IF EXISTS af_update_tasks_from_config_bonus(text, jsonb);
DROP FUNCTION IF EXISTS af_update_tasks_from_config_checklist(text);
DROP FUNCTION IF EXISTS af_update_tasks_from_config_checklist_items(text, jsonb);
DROP FUNCTION IF EXISTS af_update_tasks_from_config_practice(text, jsonb);
DROP FUNCTION IF EXISTS af_update_tasks_from_config_required(text, jsonb);
DROP FUNCTION IF EXISTS af_update_tasks_photo_chores(text, text);
DROP FUNCTION IF EXISTS af_update_tasks_practice(text, text, int, int, int, int, int);
DROP FUNCTION IF EXISTS af_update_tasks_required(text, text, text, int, int, int);
DROP FUNCTION IF EXISTS af_upsert_device(text, text, text, text, text, text, text, boolean);
DROP FUNCTION IF EXISTS af_upsert_edu_site_progress(text, jsonb, text, jsonb, text, text);
DROP FUNCTION IF EXISTS af_upsert_image_upload(text, text, text);
DROP FUNCTION IF EXISTS af_upsert_settings_row(text, text, boolean, boolean, integer);
DROP FUNCTION IF EXISTS af_upsert_user_data_columns(text, jsonb);
DROP FUNCTION IF EXISTS af_web_add_assignment(text, text, text, text, text, int, int, text, boolean);
DROP FUNCTION IF EXISTS af_web_battle_state(text);
DROP FUNCTION IF EXISTS af_web_edu_site_verification(text);
DROP FUNCTION IF EXISTS af_web_finish_battle(text, int);
DROP FUNCTION IF EXISTS af_web_list_tasks(text);
DROP FUNCTION IF EXISTS af_web_remove_assignment(text, text, text);
DROP FUNCTION IF EXISTS af_web_report_assignments(text);
DROP FUNCTION IF EXISTS af_web_save_schedule(text, jsonb, boolean);
DROP FUNCTION IF EXISTS spelling_photo_kind(text);

-- -----------------------------------------------------------------------------
-- FILE: af_get_stars_to_minutes.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo): not used (Kotlin never calls this RPC).
-- Invoked from (PostgreSQL, this repo sql/):
--   af_get_current_required_tasks.sql; af_get_tasks_required.sql; af_get_tasks_practice.sql;
--   af_get_tasks_bonus.sql; af_update_tasks_required.sql; af_update_tasks_practice.sql;
--   af_update_tasks_bonus.sql; af_update_tasks_checklist_items.sql.

-- BaerenEd: Shared helper for reward minutes. Same rules as DailyProgressManager.convertStarsToMinutes:
-- 1 star = 1 min, 2 stars = 3 min, 3 stars = 5 min; 4+ uses (stars/3)*5 + remainder (1->1, 2->3).
-- Deploy this once; used by af_update_tasks_required, af_update_tasks_practice, af_update_tasks_checklist_items.

CREATE OR REPLACE FUNCTION af_get_stars_to_minutes(p_stars int)
RETURNS int
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT CASE
    WHEN p_stars IS NULL OR p_stars <= 0 THEN 0
    WHEN p_stars = 1 THEN 1
    WHEN p_stars = 2 THEN 3
    WHEN p_stars = 3 THEN 5
    ELSE (p_stars/3)*5 + CASE p_stars % 3 WHEN 1 THEN 1 WHEN 2 THEN 3 ELSE 0 END
  END
$$;

GRANT EXECUTE ON FUNCTION af_get_stars_to_minutes(int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_catalog_as_config.sql
-- -----------------------------------------------------------------------------
-- Builds the profile config shape from web_assignments.
-- Daily reset uses this instead of the GitHub AM/BM/TE config JSON files.
-- Checklist is unused in this version, so it is not included.

CREATE OR REPLACE FUNCTION af_catalog_as_config(p_profile text)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH tasks AS (
    SELECT
      CASE a.section WHEN 'optional' THEN 'optional' WHEN 'bonus' THEN 'bonus' ELSE 'required' END AS section_id,
      a.sort_order,
      jsonb_build_object(
        'title', a.title,
        'launch', a.launch,
        'stars', a.stars,
        'url', a.url,
        'webGame', a.web_game,
        'chromePage', a.chrome_page,
        'videoSequence', a.video_sequence,
        'video', a.video,
        'totalQuestions', a.total_questions,
        'easy', a.easy,
        'easydays', a.easy_days,
        'harddays', a.hard_days,
        'extremedays', a.extreme_days,
        'displayDays', a.display_days,
        'blockOutlines', a.block_outlines,
        'description', a.description
      ) AS task
    FROM web_assignments a
    WHERE a.profile = upper(trim(p_profile))
      AND a.enabled
      AND a.section IN ('required', 'optional', 'bonus')
  )
  SELECT jsonb_build_object(
    'sections', jsonb_build_array(
      jsonb_build_object('id', 'required', 'tasks', COALESCE((
        SELECT jsonb_agg(task ORDER BY sort_order) FROM tasks WHERE section_id = 'required'
      ), '[]'::jsonb)),
      jsonb_build_object('id', 'optional', 'tasks', COALESCE((
        SELECT jsonb_agg(task ORDER BY sort_order) FROM tasks WHERE section_id = 'optional'
      ), '[]'::jsonb)),
      jsonb_build_object('id', 'bonus', 'tasks', COALESCE((
        SELECT jsonb_agg(task ORDER BY sort_order) FROM tasks WHERE section_id = 'bonus'
      ), '[]'::jsonb)),
      jsonb_build_object('id', 'checklist', 'items', COALESCE((
        SELECT jsonb_agg(
          jsonb_strip_nulls(jsonb_build_object(
            'label', a.title,
            'stars', a.stars,
            'displayDays', a.display_days
          ))
          ORDER BY a.sort_order
        )
        FROM web_assignments a
        WHERE a.profile = upper(trim(p_profile))
          AND a.section = 'checklist'
          AND a.enabled
      ), '[]'::jsonb))
    )
  );
$$;

GRANT EXECUTE ON FUNCTION af_catalog_as_config(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_from_config_practice.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpdatePracticeTasksFromConfig.
--   app/src/main/java/com/talq2me/baerened/DbProfileSessionLoader.kt  -  chained after profile load / config refresh.
--
-- After merging GitHub optional tasks into practice_tasks: if every task **visible today** is already
-- complete (same visibility + completion rules as af_get_tasks_practice), set completed=false on all
-- merged keys so the round can repeat. Matches the post-completion reset in af_update_tasks_practice and
-- fixes stuck maps when that RPC never ran (e.g. old DB function) — training map load always runs this merge.

CREATE OR REPLACE FUNCTION af_update_tasks_from_config_practice(p_profile text, p_config_json jsonb DEFAULT NULL)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  config_json jsonb;
  existing_practice jsonb;
  merged_practice jsonb;
BEGIN
  IF p_config_json IS NOT NULL AND p_config_json != 'null'::jsonb THEN
    config_json := p_config_json;
  ELSE
    config_json := af_catalog_as_config(p_profile);
    IF config_json IS NULL THEN
      RAISE WARNING 'af_update_tasks_from_config_practice: no catalog rows for %', p_profile;
      RETURN;
    END IF;
  END IF;

  SELECT COALESCE(practice_tasks, '{}'::jsonb) INTO existing_practice FROM user_data WHERE profile = p_profile;

  SELECT COALESCE(
    (
      SELECT jsonb_object_agg(
        t->>'title',
        jsonb_build_object(
          'times_completed', COALESCE((existing_practice->(t->>'title'))->>'times_completed', '0')::int,
          'completed', COALESCE(existing_practice->(t->>'title')->'completed', to_jsonb(false)),
          'correct', existing_practice->(t->>'title')->'correct',
          'incorrect', existing_practice->(t->>'title')->'incorrect',
          'questions_answered', existing_practice->(t->>'title')->'questions_answered',
          'stars', t->'stars',
          'launch', t->'launch',
          'url', t->'url',
          'webGame', t->'webGame',
          'chromePage', t->'chromePage',
          'videoSequence', t->'videoSequence',
          'video', t->'video',
          'playlistId', t->'playlistId',
          'blockOutlines', t->'blockOutlines',
          'rewardId', t->'rewardId',
          'totalQuestions', t->'totalQuestions',
          'easy', t->'easy',
          'easydays', t->'easydays',
          'harddays', t->'harddays',
          'extremedays', t->'extremedays',
          'showdays', t->'showdays',
          'hidedays', t->'hidedays',
          'displayDays', t->'displayDays',
          'disable', t->'disable'
        )
      )
      FROM jsonb_array_elements(config_json->'sections') AS sec,
           jsonb_array_elements(COALESCE(sec->'tasks', '[]'::jsonb)) AS t
      WHERE sec->>'id' = 'optional'
    ),
    '{}'::jsonb
  ) INTO merged_practice;

  -- Visible-today round reset (aligned with af_get_tasks_practice + af_update_tasks_practice).
  IF EXISTS (SELECT 1 FROM jsonb_each(merged_practice))
     AND (
       WITH p AS (
         SELECT
           merged_practice AS v_tasks,
           (now() AT TIME ZONE 'America/Toronto')::date AS v_today_date,
           lower(to_char((now() AT TIME ZONE 'America/Toronto'), 'Dy')) AS v_today_short
       ),
       vis AS (
         SELECT
           e.key,
           e.value,
           CASE
             WHEN (e.value ? 'completed') THEN COALESCE((e.value->>'completed')::boolean, false)
             ELSE COALESCE((e.value->>'times_completed')::int, 0) > 0
           END AS is_done
         FROM p
         CROSS JOIN jsonb_each(p.v_tasks) AS e(key, value)
         WHERE
           NOT (
             NULLIF(TRIM(COALESCE(e.value->>'disable', '')), '') IS NOT NULL
             AND to_date(e.value->>'disable', 'Mon DD, YYYY') IS NOT NULL
             AND p.v_today_date < to_date(e.value->>'disable', 'Mon DD, YYYY')
           )
           AND NOT EXISTS (
             SELECT 1
             FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'hidedays', ''), ' ', '')), ',')) AS d(day_token)
             WHERE d.day_token = p.v_today_short
           )
           AND (
             NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NULL
             OR EXISTS (
               SELECT 1
               FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
               WHERE d.day_token = p.v_today_short
             )
           )
           AND (
             NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NOT NULL
             OR NULLIF(TRIM(COALESCE(e.value->>'showdays', '')), '') IS NULL
             OR EXISTS (
               SELECT 1
               FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'showdays', ''), ' ', '')), ',')) AS d(day_token)
               WHERE d.day_token = p.v_today_short
             )
           )
       )
       SELECT (SELECT COUNT(*)::int FROM vis) > 0
              AND NOT EXISTS (SELECT 1 FROM vis WHERE NOT vis.is_done)
     )
  THEN
    SELECT jsonb_object_agg(
      e.key,
      e.value || jsonb_build_object('completed', false)
    )
    INTO merged_practice
    FROM jsonb_each(merged_practice) AS e;
  END IF;

  UPDATE user_data SET
    practice_tasks = merged_practice,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_from_config_practice(text, jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_from_config_bonus.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpdateBonusTasksFromConfig.
--   app/src/main/java/com/talq2me/baerened/DbProfileSessionLoader.kt  -  chained after profile load / config refresh.

CREATE OR REPLACE FUNCTION af_update_tasks_from_config_bonus(p_profile text, p_config_json jsonb DEFAULT NULL)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  config_json jsonb;
  existing_bonus jsonb;
  merged_bonus jsonb;
BEGIN
  IF p_config_json IS NOT NULL AND p_config_json != 'null'::jsonb THEN
    config_json := p_config_json;
  ELSE
    config_json := af_catalog_as_config(p_profile);
    IF config_json IS NULL THEN
      RAISE WARNING 'af_update_tasks_from_config_bonus: no catalog rows for %', p_profile;
      RETURN;
    END IF;
  END IF;

  SELECT COALESCE(bonus_tasks, '{}'::jsonb) INTO existing_bonus FROM user_data WHERE profile = p_profile;

  SELECT COALESCE(
    (
      SELECT jsonb_object_agg(
        t->>'title',
        jsonb_build_object(
          'times_completed', COALESCE((existing_bonus->(t->>'title'))->>'times_completed', '0')::int,
          'correct', existing_bonus->(t->>'title')->'correct',
          'incorrect', existing_bonus->(t->>'title')->'incorrect',
          'questions_answered', existing_bonus->(t->>'title')->'questions_answered',
          'stars', t->'stars',
          'launch', t->'launch',
          'url', t->'url',
          'webGame', t->'webGame',
          'chromePage', t->'chromePage',
          'videoSequence', t->'videoSequence',
          'video', t->'video',
          'playlistId', t->'playlistId',
          'blockOutlines', t->'blockOutlines',
          'rewardId', t->'rewardId',
          'totalQuestions', t->'totalQuestions',
          'easy', t->'easy',
          'easydays', t->'easydays',
          'harddays', t->'harddays',
          'extremedays', t->'extremedays',
          'showdays', t->'showdays',
          'hidedays', t->'hidedays',
          'displayDays', t->'displayDays',
          'disable', t->'disable'
        )
      )
      FROM jsonb_array_elements(config_json->'sections') AS sec,
           jsonb_array_elements(COALESCE(sec->'tasks', '[]'::jsonb)) AS t
      WHERE sec->>'id' = 'bonus'
    ),
    '{}'::jsonb
  ) INTO merged_bonus;

  UPDATE user_data SET
    bonus_tasks = merged_bonus,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_from_config_bonus(text, jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_story_read_assigned_today.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   sql/af_get_tasks_required.sql
--   sql/af_update_tasks_from_config_required.sql
--   sql/af_get_current_required_tasks.sql

-- storyRead task.url: bookId?start=YYYY-MM-DD&days=0,1-3,4-8
-- p_next_page is game_indices['storyRead_<bookId>'] (0/missing = 1).
-- Returns true when the kid has a non-empty catch-up session today, or the schedule is past.

DROP FUNCTION IF EXISTS af_story_read_assigned_today(text, date, int);

CREATE OR REPLACE FUNCTION af_story_read_assigned_today(
  p_url text,
  p_today date,
  p_next_page int
)
RETURNS boolean
LANGUAGE plpgsql
IMMUTABLE
AS $$
DECLARE
  v_q text;
  v_start text;
  v_days text;
  v_start_date date;
  v_day_index int;
  v_next int;
  v_due_end int := 0;
  v_token text;
  v_end int;
  v_i int;
  v_days_arr text[];
  v_dash int;
  v_n int;
BEGIN
  IF p_url IS NULL OR btrim(p_url) = '' THEN
    RETURN true;
  END IF;
  v_next := COALESCE(NULLIF(p_next_page, 0), 1);
  v_q := substring(p_url from '\?(.*)$');
  IF v_q IS NULL OR v_q = '' THEN
    RETURN true;
  END IF;

  v_start := (regexp_match(v_q, '(?:^|&)start=([^&]*)'))[1];
  v_days := (regexp_match(v_q, '(?:^|&)days=([^&]*)'))[1];

  IF v_days IS NULL OR btrim(v_days) = '' THEN
    RETURN true;
  END IF;

  IF v_start IS NOT NULL AND btrim(v_start) <> '' THEN
    BEGIN
      v_start_date := v_start::date;
    EXCEPTION WHEN others THEN
      v_start_date := NULL;
    END;
  END IF;

  IF v_start_date IS NOT NULL AND p_today < v_start_date THEN
    RETURN false;
  END IF;

  v_days_arr := string_to_array(v_days, ',');
  v_n := COALESCE(array_length(v_days_arr, 1), 0);

  IF v_start_date IS NULL THEN
    v_day_index := GREATEST(v_n - 1, 0);
  ELSE
    v_day_index := (p_today - v_start_date);
  END IF;

  IF v_day_index >= v_n THEN
    RETURN true;
  END IF;

  FOR v_i IN 1..LEAST(v_day_index + 1, v_n) LOOP
    v_token := btrim(COALESCE(v_days_arr[v_i], ''));
    IF v_token = '' OR v_token = '0' THEN
      CONTINUE;
    END IF;
    v_dash := position('-' in v_token);
    BEGIN
      IF v_dash > 0 THEN
        v_end := substring(v_token from v_dash + 1)::int;
      ELSE
        v_end := v_token::int;
      END IF;
    EXCEPTION WHEN others THEN
      v_end := 0;
    END;
    IF v_end > v_due_end THEN
      v_due_end := v_end;
    END IF;
  END LOOP;

  RETURN v_due_end >= v_next;
END;
$$;

GRANT EXECUTE ON FUNCTION af_story_read_assigned_today(text, date, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_from_config_required.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpdateRequiredTasksFromConfig.
--   app/src/main/java/com/talq2me/baerened/DbProfileSessionLoader.kt  -  chained after profile load / config refresh.

CREATE OR REPLACE FUNCTION af_update_tasks_from_config_required(p_profile text, p_config_json jsonb DEFAULT NULL)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  config_json jsonb;
  existing_required jsonb;
  merged_required jsonb;
  v_today_short text := lower(to_char((NOW() AT TIME ZONE 'America/Toronto'), 'Dy'));
  v_today_date date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  v_possible_stars int := 0;
  v_game_indices jsonb;
BEGIN
  IF p_config_json IS NOT NULL AND p_config_json != 'null'::jsonb THEN
    config_json := p_config_json;
  ELSE
    config_json := af_catalog_as_config(p_profile);
    IF config_json IS NULL THEN
      RAISE WARNING 'af_update_tasks_from_config_required: no catalog rows for %', p_profile;
      RETURN;
    END IF;
  END IF;

  SELECT COALESCE(required_tasks, '{}'::jsonb), COALESCE(game_indices, '{}'::jsonb)
  INTO existing_required, v_game_indices
  FROM user_data
  WHERE profile = p_profile;

  SELECT COALESCE(
    (
      SELECT jsonb_object_agg(
        t->>'title',
        jsonb_build_object(
          'status', CASE
            WHEN (
              af_lesson_content_key(p_profile, t->>'launch', t->>'url') IS NOT NULL
              AND af_lesson_content_key(p_profile, t->>'launch', t->>'url')
                  = NULLIF(v_game_indices->>'lesson_passed_' || (t->>'launch'), '')
            ) THEN 'complete'
            WHEN (
              af_lesson_content_key(p_profile, t->>'launch', t->>'url') IS NOT NULL
              AND NULLIF(v_game_indices->>'lesson_passed_' || (t->>'launch'), '') IS NOT NULL
              AND af_lesson_content_key(p_profile, t->>'launch', t->>'url')
                  IS DISTINCT FROM NULLIF(v_game_indices->>'lesson_passed_' || (t->>'launch'), '')
            ) THEN 'incomplete'
            ELSE COALESCE((existing_required->(t->>'title'))->>'status', 'incomplete')
          END,
          'correct', existing_required->(t->>'title')->'correct',
          'incorrect', existing_required->(t->>'title')->'incorrect',
          'questions', existing_required->(t->>'title')->'questions',
          'stars', t->'stars',
          'launch', t->'launch',
          'url', t->'url',
          'webGame', t->'webGame',
          'chromePage', t->'chromePage',
          'videoSequence', t->'videoSequence',
          'video', t->'video',
          'playlistId', t->'playlistId',
          'blockOutlines', t->'blockOutlines',
          'rewardId', t->'rewardId',
          'totalQuestions', t->'totalQuestions',
          'easy', t->'easy',
          'easydays', t->'easydays',
          'harddays', t->'harddays',
          'extremedays', t->'extremedays',
          'showdays', t->'showdays',
          'hidedays', t->'hidedays',
          'displayDays', t->'displayDays',
          'disable', t->'disable'
        )
      )
      FROM jsonb_array_elements(config_json->'sections') AS sec,
           jsonb_array_elements(COALESCE(sec->'tasks', '[]'::jsonb)) AS t
      WHERE sec->>'id' = 'required'
    ),
    '{}'::jsonb
  ) INTO merged_required;

  SELECT COALESCE(SUM(COALESCE((e.value->>'stars')::int, 0)), 0)
  INTO v_possible_stars
  FROM jsonb_each(COALESCE(merged_required, '{}'::jsonb)) AS e(key, value)
  WHERE
    NOT (
      NULLIF(TRIM(COALESCE(e.value->>'disable', '')), '') IS NOT NULL
      AND to_date(e.value->>'disable', 'Mon DD, YYYY') IS NOT NULL
      AND v_today_date < to_date(e.value->>'disable', 'Mon DD, YYYY')
    )
    AND NOT EXISTS (
      SELECT 1
      FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'hidedays', ''), ' ', '')), ',')) AS d(day_token)
      WHERE d.day_token = v_today_short
    )
    AND (
      NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NULL
      OR EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = v_today_short
      )
    )
    AND (
      NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NOT NULL
      OR NULLIF(TRIM(COALESCE(e.value->>'showdays', '')), '') IS NULL
      OR EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'showdays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = v_today_short
      )
    )
    AND (
      COALESCE(e.value->>'launch', '') IS DISTINCT FROM 'storyRead'
      OR COALESCE(e.value->>'status', '') = 'complete'
      OR af_story_read_assigned_today(
           e.value->>'url',
           v_today_date,
           COALESCE(
             (COALESCE(v_game_indices, '{}'::jsonb) ->> ('storyRead_' || split_part(COALESCE(e.value->>'url', ''), '?', 1)))::int,
             0
           )
         )
    );

  UPDATE user_data
  SET
    required_tasks = merged_required,
    possible_stars = v_possible_stars,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_from_config_required(text, jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_from_config_checklist.sql
-- -----------------------------------------------------------------------------
-- Merge enabled checklist rows from web_assignments into user_data.checklist_items (preserves done per label).

CREATE OR REPLACE FUNCTION af_update_tasks_from_config_checklist(p_profile text)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  existing jsonb;
  merged jsonb;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  SELECT COALESCE(checklist_items, '{}'::jsonb) INTO existing
  FROM user_data
  WHERE profile = v_profile;

  SELECT COALESCE(
    jsonb_object_agg(
      a.title,
      jsonb_strip_nulls(jsonb_build_object(
        'done', COALESCE((existing->a.title->>'done')::boolean, false),
        'stars', a.stars,
        'displayDays', a.display_days,
        'verification_status', existing->a.title->'verification_status',
        'verification_note', existing->a.title->'verification_note',
        'verified_at', existing->a.title->'verified_at'
      ))
    ),
    '{}'::jsonb
  )
  INTO merged
  FROM web_assignments a
  WHERE a.profile = v_profile
    AND a.section = 'checklist'
    AND a.enabled;

  UPDATE user_data
  SET
    checklist_items = COALESCE(merged, '{}'::jsonb),
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = v_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_from_config_checklist(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_from_config_checklist_items.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpdateChecklistItemsFromConfig (RPC af_update_tasks_from_config_checklist_items).
--   app/src/main/java/com/talq2me/baerened/DbProfileSessionLoader.kt  -  chained after profile load / config refresh.
--
-- When the schedule editor has enabled checklist rows (Rallye Lecture and other site tasks),
-- those rows are the checklist. Opening the trainer map must not replace them with the
-- GitHub profile file. Profiles with no schedule-editor checklist still use that file.

CREATE OR REPLACE FUNCTION af_update_tasks_from_config_checklist_items(p_profile text, p_config_json jsonb DEFAULT NULL)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  github_url text;
  config_json jsonb;
  http_status int;
  existing_checklist jsonb;
  merged_checklist jsonb;
  web_checklist jsonb;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  github_url := 'https://talq2me.github.io/BaerenEd-Android-App/app/src/main/assets/config/' || v_profile || '_config.json';

  IF p_config_json IS NOT NULL AND p_config_json != 'null'::jsonb THEN
    config_json := p_config_json;
  ELSE
    SELECT r.status, r.content::jsonb INTO http_status, config_json FROM http_get(github_url) r LIMIT 1;
    IF http_status != 200 OR config_json IS NULL THEN
      RAISE WARNING 'af_update_tasks_from_config_checklist_items: failed to fetch config for %', p_profile;
      config_json := NULL;
    END IF;
  END IF;

  SELECT COALESCE(checklist_items, '{}'::jsonb) INTO existing_checklist
  FROM user_data
  WHERE profile = v_profile;

  IF existing_checklist IS NULL THEN
    existing_checklist := '{}'::jsonb;
  END IF;

  IF config_json IS NULL THEN
    merged_checklist := existing_checklist;
  ELSE
    SELECT COALESCE(
      (
        SELECT jsonb_object_agg(
          it->>'label',
          jsonb_strip_nulls(jsonb_build_object(
            'done', COALESCE((existing_checklist->(it->>'label')->>'done')::boolean, false),
            'stars', COALESCE((it->>'stars')::int, 0),
            'id', it->'id',
            'showdays', it->'showdays',
            'hidedays', it->'hidedays',
            'displayDays', it->'displayDays',
            'launch', to_jsonb('checklist_' || COALESCE(it->>'id', it->>'label')),
            'verification_status', existing_checklist->(it->>'label')->'verification_status',
            'verification_note', existing_checklist->(it->>'label')->'verification_note',
            'verified_at', existing_checklist->(it->>'label')->'verified_at'
          ))
        )
        FROM jsonb_array_elements(config_json->'sections') AS sec
        CROSS JOIN LATERAL jsonb_array_elements(COALESCE(sec->'items', '[]'::jsonb)) AS it
        WHERE NULLIF(btrim(it->>'label'), '') IS NOT NULL
          AND sec->'items' IS NOT NULL
          AND jsonb_array_length(COALESCE(sec->'items', '[]'::jsonb)) > 0
      ),
      '{}'::jsonb
    ) INTO merged_checklist;
  END IF;

  SELECT COALESCE(
    (
      SELECT jsonb_object_agg(
        a.title,
        jsonb_strip_nulls(jsonb_build_object(
          'done', COALESCE((existing_checklist->a.title->>'done')::boolean, false),
          'stars', COALESCE(a.stars, 0),
          'id', COALESCE(
            merged_checklist->a.title->'id',
            existing_checklist->a.title->'id',
            to_jsonb(a.title)
          ),
          'displayDays', to_jsonb(NULLIF(btrim(a.display_days), '')),
          'launch', to_jsonb(
            'checklist_' || COALESCE(
              NULLIF(merged_checklist->a.title->>'id', ''),
              NULLIF(existing_checklist->a.title->>'id', ''),
              a.title
            )
          ),
          'verification_status', existing_checklist->a.title->'verification_status',
          'verification_note', existing_checklist->a.title->'verification_note',
          'verified_at', existing_checklist->a.title->'verified_at'
        ))
      )
      FROM (
        SELECT DISTINCT ON (title)
          title, stars, display_days
        FROM web_assignments
        WHERE profile = v_profile
          AND section = 'checklist'
          AND enabled
          AND NULLIF(btrim(title), '') IS NOT NULL
        ORDER BY title, sort_order DESC
      ) a
    ),
    '{}'::jsonb
  ) INTO web_checklist;

  IF web_checklist IS NOT NULL AND web_checklist <> '{}'::jsonb THEN
    merged_checklist := web_checklist;
  ELSE
    merged_checklist := COALESCE(merged_checklist, existing_checklist, '{}'::jsonb);
  END IF;

  UPDATE user_data
  SET
    checklist_items = merged_checklist,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = v_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_from_config_checklist_items(text, jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_daily_reset.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfDailyReset.
--   app/src/main/java/com/talq2me/baerened/UserDataRepository.kt  -  fetchUserData before download.

-- BaerenEd: Daily reset applied at read time (AF = "at fetch").
-- Call this before reading user_data so the row for the given profile with last_reset date not equal to today (Toronto time)
-- gets reset: blank required_tasks, checklist_items, practice_tasks, berries_earned, banked_mins, chores, photo_chores;
-- set last_reset and last_updated to now() in America/Toronto. Does not change coins_earned, pokemon_unlocked, game_indices.
-- When a reset row was updated (FOUND), repopulates task columns from web_assignments via af_update_*
-- (full implementations are in the per-function af_update_* files in sql/).
-- Run in Supabase SQL Editor once to create the function; then call via PostgREST: POST /rest/v1/rpc/af_daily_reset with body {"p_profile": "AM"}

CREATE OR REPLACE FUNCTION af_daily_reset(p_profile text)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  today_est date;
BEGIN
  today_est := (NOW() AT TIME ZONE 'America/Toronto')::date;

  UPDATE user_data
  SET
    last_reset = (NOW() AT TIME ZONE 'America/Toronto'),
    last_updated = (NOW() AT TIME ZONE 'America/Toronto'),
    required_tasks = '{}'::jsonb,
    checklist_items = '{}'::jsonb,
    practice_tasks = '{}'::jsonb,
    bonus_tasks = '{}'::jsonb,
    berries_earned = 0,
    banked_mins = 0,
    reward_time_expiry = NULL,
    prize_unlocked = NULL,
    chores = '[]'::jsonb,
    photo_chores = '{}'::jsonb
  WHERE profile = p_profile
    AND (last_reset IS NULL OR last_reset::date IS DISTINCT FROM today_est);

  IF FOUND THEN
    PERFORM af_update_tasks_from_config_required(p_profile);
    PERFORM af_update_tasks_from_config_practice(p_profile);
    PERFORM af_update_tasks_from_config_bonus(p_profile);
    PERFORM af_update_tasks_from_config_checklist(p_profile);
  END IF;
END;
$$;

-- Grant execute to anon and authenticated so Supabase API can call it
GRANT EXECUTE ON FUNCTION af_daily_reset(text) TO anon;
GRANT EXECUTE ON FUNCTION af_daily_reset(text) TO authenticated;
GRANT EXECUTE ON FUNCTION af_daily_reset(text) TO service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_current_required_tasks.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   (no Kotlin string match for this RPC name in this repo  -  optional / legacy / manual PostgREST.)
-- Invoked from (PostgreSQL, this repo sql/):
--   Uses af_get_stars_to_minutes; may be referenced by older DB setups or tooling.

-- BaerenEd: Today's visible required tasks + checklist items from user_data.
-- One row per task (required + visible checklist), sorted by name.
--
-- Columns (real table columns for PostgREST / SELECT * — not one json blob):
--   task_name          — key in required_tasks or checklist_items JSON
--   completion_status  — 'complete' | 'incomplete'
--   berry_value        — stars for that task
--   mins_value         — af_get_stars_to_minutes(stars)
--
-- Call:
--   POST /rest/v1/rpc/af_get_current_required_tasks {"p_profile":"AM"}
--   Or: SELECT * FROM af_get_current_required_tasks('AM');

DROP FUNCTION IF EXISTS af_get_current_required_tasks(text);

CREATE OR REPLACE FUNCTION af_get_current_required_tasks(p_profile text)
RETURNS TABLE (
  task_name text,
  completion_status text,
  berry_value int,
  mins_value int
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH params AS (
    SELECT
      COALESCE(ud.required_tasks, '{}'::jsonb) AS v_required,
      COALESCE(ud.checklist_items, '{}'::jsonb) AS v_checklist,
      COALESCE(ud.game_indices, '{}'::jsonb) AS v_game_indices,
      lower(to_char((now() AT TIME ZONE 'America/Toronto'), 'Dy')) AS v_today_short,
      (now() AT TIME ZONE 'America/Toronto')::date AS v_today_date
    FROM (SELECT 1) AS _one
    LEFT JOIN user_data ud ON ud.profile = p_profile
  ),
  visible_required AS (
    SELECT
      e.key AS item_name,
      coalesce(e.value->>'status', 'incomplete') AS status_text,
      coalesce((e.value->>'stars')::int, 0) AS stars
    FROM params p
    CROSS JOIN jsonb_each(p.v_required) AS e(key, value)
    WHERE
      NOT (
        nullif(trim(coalesce(e.value->>'disable', '')), '') IS NOT NULL
        AND to_date(e.value->>'disable', 'Mon DD, YYYY') IS NOT NULL
        AND p.v_today_date < to_date(e.value->>'disable', 'Mon DD, YYYY')
      )
      AND NOT EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(coalesce(e.value->>'hidedays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = p.v_today_short
      )
      AND (
        nullif(trim(coalesce(e.value->>'displayDays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(coalesce(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
      AND (
        nullif(trim(coalesce(e.value->>'displayDays', '')), '') IS NOT NULL
        OR nullif(trim(coalesce(e.value->>'showdays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(coalesce(e.value->>'showdays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
      AND (
        COALESCE(e.value->>'launch', '') IS DISTINCT FROM 'storyRead'
        OR COALESCE(e.value->>'status', '') = 'complete'
        OR af_story_read_assigned_today(
             e.value->>'url',
             p.v_today_date,
             COALESCE(
               (p.v_game_indices ->> ('storyRead_' || split_part(COALESCE(e.value->>'url', ''), '?', 1)))::int,
               0
             )
           )
      )
  ),
  visible_checklist AS (
    SELECT
      e.key AS item_name,
      CASE WHEN coalesce((e.value->>'done')::boolean, false) THEN 'complete' ELSE 'incomplete' END AS status_text,
      coalesce((e.value->>'stars')::int, 0) AS stars
    FROM params p
    CROSS JOIN jsonb_each(p.v_checklist) AS e(key, value)
    WHERE
      nullif(trim(coalesce(e.value->>'displayDays', '')), '') IS NULL
      OR EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(coalesce(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = p.v_today_short
      )
  ),
  combined AS (
    SELECT item_name, status_text, stars FROM visible_required
    UNION ALL
    SELECT item_name, status_text, stars FROM visible_checklist
  )
  SELECT
    c.item_name::text AS task_name,
    c.status_text::text AS completion_status,
    c.stars::int AS berry_value,
    af_get_stars_to_minutes(c.stars)::int AS mins_value
  FROM combined c
  ORDER BY c.item_name;
$$;

GRANT EXECUTE ON FUNCTION af_get_current_required_tasks(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_tasks_required.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetRequiredTasksRows (invokeRpcProfileReturningJsonArray "af_get_tasks_required").
--   app/src/main/java/com/talq2me/baerened/TrainerMapTaskMerge.kt  -  prepareFromDbStrict.

-- BaerenEd: Required + checklist task rows from user_data JSON (trainer map).
-- POST /rest/v1/rpc/af_get_tasks_required {"p_profile":"AM"}

DROP FUNCTION IF EXISTS af_get_tasks_required_v2(text);
DROP FUNCTION IF EXISTS af_get_tasks_required(text);

CREATE OR REPLACE FUNCTION af_get_tasks_required(p_profile text)
RETURNS TABLE (
  task_name text,
  completion_status text,
  berry_value int,
  mins_value int,
  launch text,
  url text,
  web_game boolean,
  chrome_page boolean,
  video_sequence text,
  playlist_id text,
  total_questions int,
  reward_id text,
  easy boolean,
  easydays text,
  harddays text,
  extremedays text,
  block_outlines boolean,
  is_checklist boolean
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH params AS (
    SELECT
      COALESCE(ud.required_tasks, '{}'::jsonb) AS v_required,
      COALESCE(ud.checklist_items, '{}'::jsonb) AS v_checklist,
      COALESCE(ud.game_indices, '{}'::jsonb) AS v_game_indices,
      lower(to_char((now() AT TIME ZONE 'America/Toronto'), 'Dy')) AS v_today_short,
      (now() AT TIME ZONE 'America/Toronto')::date AS v_today_date
    FROM (SELECT 1) AS _one
    LEFT JOIN user_data ud ON ud.profile = p_profile
  ),
  visible_required AS (
    SELECT
      e.key::text AS task_name,
      COALESCE(e.value->>'status', 'incomplete')::text AS completion_status,
      COALESCE((e.value->>'stars')::int, 0) AS berry_value,
      (e.value->>'launch')::text AS launch,
      (e.value->>'url')::text AS url,
      COALESCE((e.value->>'webGame')::boolean, false) AS web_game,
      COALESCE((e.value->>'chromePage')::boolean, false) AS chrome_page,
      (e.value->>'videoSequence')::text AS video_sequence,
      (e.value->>'playlistId')::text AS playlist_id,
      (e.value->>'totalQuestions')::int AS total_questions,
      (e.value->>'rewardId')::text AS reward_id,
      COALESCE((e.value->>'easy')::boolean, false) AS easy,
      (e.value->>'easydays')::text AS easydays,
      (e.value->>'harddays')::text AS harddays,
      (e.value->>'extremedays')::text AS extremedays,
      COALESCE((e.value->>'blockOutlines')::boolean, false) AS block_outlines,
      false AS is_checklist
    FROM params p
    CROSS JOIN jsonb_each(p.v_required) AS e(key, value)
    WHERE
      NOT (
        NULLIF(TRIM(COALESCE(e.value->>'disable', '')), '') IS NOT NULL
        AND to_date(e.value->>'disable', 'Mon DD, YYYY') IS NOT NULL
        AND p.v_today_date < to_date(e.value->>'disable', 'Mon DD, YYYY')
      )
      AND NOT EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'hidedays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = p.v_today_short
      )
      AND (
        NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
      AND (
        NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NOT NULL
        OR NULLIF(TRIM(COALESCE(e.value->>'showdays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'showdays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
      AND (
        COALESCE(e.value->>'launch', '') IS DISTINCT FROM 'storyRead'
        OR COALESCE(e.value->>'status', '') = 'complete'
        OR af_story_read_assigned_today(
             e.value->>'url',
             p.v_today_date,
             COALESCE(
               (p.v_game_indices ->> ('storyRead_' || split_part(COALESCE(e.value->>'url', ''), '?', 1)))::int,
               0
             )
           )
      )
  ),
  visible_checklist AS (
    SELECT
      e.key::text AS task_name,
      CASE WHEN COALESCE((e.value->>'done')::boolean, false) THEN 'complete' ELSE 'incomplete' END AS completion_status,
      COALESCE((e.value->>'stars')::int, 0) AS berry_value,
      COALESCE((e.value->>'launch')::text, 'checklist_' || COALESCE(NULLIF(e.value->>'id', ''), e.key)) AS launch,
      NULL::text AS url,
      false AS web_game,
      false AS chrome_page,
      NULL::text AS video_sequence,
      NULL::text AS playlist_id,
      NULL::int AS total_questions,
      NULL::text AS reward_id,
      false AS easy,
      NULL::text AS easydays,
      NULL::text AS harddays,
      NULL::text AS extremedays,
      false AS block_outlines,
      true AS is_checklist
    FROM params p
    CROSS JOIN jsonb_each(p.v_checklist) AS e(key, value)
    WHERE
      NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NULL
      OR EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = p.v_today_short
      )
  )
  SELECT
    v.task_name,
    v.completion_status,
    v.berry_value,
    af_get_stars_to_minutes(v.berry_value)::int AS mins_value,
    v.launch,
    v.url,
    v.web_game,
    v.chrome_page,
    v.video_sequence,
    v.playlist_id,
    v.total_questions,
    v.reward_id,
    v.easy,
    v.easydays,
    v.harddays,
    v.extremedays,
    v.block_outlines,
    v.is_checklist
  FROM (
    SELECT * FROM visible_required
    UNION ALL
    SELECT * FROM visible_checklist
  ) v
  ORDER BY v.task_name;
$$;

GRANT EXECUTE ON FUNCTION af_get_tasks_required(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_tasks_practice.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetPracticeTasksRows ("af_get_tasks_practice").
--   app/src/main/java/com/talq2me/baerened/TrainerMapTaskMerge.kt  -  prepareFromDbStrict.

-- BaerenEd: Practice (optional map) task rows from user_data JSON.
-- completion_status: uses practice_tasks.<title>.completed when that key exists (matches af_update_tasks_practice);
--   otherwise legacy rule times_completed > 0.
-- POST /rest/v1/rpc/af_get_tasks_practice {"p_profile":"AM"}

DROP FUNCTION IF EXISTS af_get_tasks_practice_v2(text);

CREATE OR REPLACE FUNCTION af_get_tasks_practice(p_profile text)
RETURNS TABLE (
  task_name text,
  completion_status text,
  berry_value int,
  mins_value int,
  launch text,
  url text,
  web_game boolean,
  chrome_page boolean,
  video_sequence text,
  playlist_id text,
  total_questions int,
  reward_id text,
  easy boolean,
  easydays text,
  harddays text,
  extremedays text,
  block_outlines boolean,
  is_checklist boolean
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH params AS (
    SELECT
      COALESCE(ud.practice_tasks, '{}'::jsonb) AS v_tasks,
      lower(to_char((now() AT TIME ZONE 'America/Toronto'), 'Dy')) AS v_today_short,
      (now() AT TIME ZONE 'America/Toronto')::date AS v_today_date
    FROM (SELECT 1) AS _one
    LEFT JOIN user_data ud ON ud.profile = p_profile
  ),
  visible AS (
    SELECT
      e.key::text AS task_name,
      CASE
        WHEN (e.value ? 'completed') THEN
          CASE WHEN COALESCE((e.value->>'completed')::boolean, false) THEN 'complete' ELSE 'incomplete' END
        ELSE
          CASE WHEN COALESCE((e.value->>'times_completed')::int, 0) > 0 THEN 'complete' ELSE 'incomplete' END
      END AS completion_status,
      COALESCE((e.value->>'stars')::int, 0) AS berry_value,
      (e.value->>'launch')::text AS launch,
      (e.value->>'url')::text AS url,
      COALESCE((e.value->>'webGame')::boolean, false) AS web_game,
      COALESCE((e.value->>'chromePage')::boolean, false) AS chrome_page,
      (e.value->>'videoSequence')::text AS video_sequence,
      (e.value->>'playlistId')::text AS playlist_id,
      (e.value->>'totalQuestions')::int AS total_questions,
      (e.value->>'rewardId')::text AS reward_id,
      COALESCE((e.value->>'easy')::boolean, false) AS easy,
      (e.value->>'easydays')::text AS easydays,
      (e.value->>'harddays')::text AS harddays,
      (e.value->>'extremedays')::text AS extremedays,
      COALESCE((e.value->>'blockOutlines')::boolean, false) AS block_outlines,
      false AS is_checklist
    FROM params p
    CROSS JOIN jsonb_each(p.v_tasks) AS e(key, value)
    WHERE
      NOT (
        NULLIF(TRIM(COALESCE(e.value->>'disable', '')), '') IS NOT NULL
        AND to_date(e.value->>'disable', 'Mon DD, YYYY') IS NOT NULL
        AND p.v_today_date < to_date(e.value->>'disable', 'Mon DD, YYYY')
      )
      AND NOT EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'hidedays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = p.v_today_short
      )
      AND (
        NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
      AND (
        NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NOT NULL
        OR NULLIF(TRIM(COALESCE(e.value->>'showdays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'showdays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
  )
  SELECT
    v.task_name,
    v.completion_status,
    v.berry_value,
    af_get_stars_to_minutes(v.berry_value)::int AS mins_value,
    v.launch,
    v.url,
    v.web_game,
    v.chrome_page,
    v.video_sequence,
    v.playlist_id,
    v.total_questions,
    v.reward_id,
    v.easy,
    v.easydays,
    v.harddays,
    v.extremedays,
    v.block_outlines,
    v.is_checklist
  FROM visible v
  ORDER BY v.task_name;
$$;

GRANT EXECUTE ON FUNCTION af_get_tasks_practice(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_tasks_bonus.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetBonusTasksRows ("af_get_tasks_bonus").
--   app/src/main/java/com/talq2me/baerened/TrainerMapTaskMerge.kt  -  prepareFromDbStrict.

-- BaerenEd: Bonus map task rows from user_data JSON.
-- POST /rest/v1/rpc/af_get_tasks_bonus {"p_profile":"AM"}

DROP FUNCTION IF EXISTS af_get_tasks_bonus_v2(text);

CREATE OR REPLACE FUNCTION af_get_tasks_bonus(p_profile text)
RETURNS TABLE (
  task_name text,
  completion_status text,
  berry_value int,
  mins_value int,
  launch text,
  url text,
  web_game boolean,
  chrome_page boolean,
  video_sequence text,
  playlist_id text,
  total_questions int,
  reward_id text,
  easy boolean,
  easydays text,
  harddays text,
  extremedays text,
  block_outlines boolean,
  is_checklist boolean
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH params AS (
    SELECT
      COALESCE(ud.bonus_tasks, '{}'::jsonb) AS v_tasks,
      lower(to_char((now() AT TIME ZONE 'America/Toronto'), 'Dy')) AS v_today_short,
      (now() AT TIME ZONE 'America/Toronto')::date AS v_today_date
    FROM (SELECT 1) AS _one
    LEFT JOIN user_data ud ON ud.profile = p_profile
  ),
  visible AS (
    -- Bonus tasks are always playable: they never show as complete/disabled, regardless of times_completed.
    SELECT
      e.key::text AS task_name,
      'incomplete'::text AS completion_status,
      COALESCE((e.value->>'stars')::int, 0) AS berry_value,
      (e.value->>'launch')::text AS launch,
      (e.value->>'url')::text AS url,
      COALESCE((e.value->>'webGame')::boolean, false) AS web_game,
      COALESCE((e.value->>'chromePage')::boolean, false) AS chrome_page,
      (e.value->>'videoSequence')::text AS video_sequence,
      (e.value->>'playlistId')::text AS playlist_id,
      (e.value->>'totalQuestions')::int AS total_questions,
      (e.value->>'rewardId')::text AS reward_id,
      COALESCE((e.value->>'easy')::boolean, false) AS easy,
      (e.value->>'easydays')::text AS easydays,
      (e.value->>'harddays')::text AS harddays,
      (e.value->>'extremedays')::text AS extremedays,
      COALESCE((e.value->>'blockOutlines')::boolean, false) AS block_outlines,
      false AS is_checklist
    FROM params p
    CROSS JOIN jsonb_each(p.v_tasks) AS e(key, value)
    WHERE
      NOT (
        NULLIF(TRIM(COALESCE(e.value->>'disable', '')), '') IS NOT NULL
        AND to_date(e.value->>'disable', 'Mon DD, YYYY') IS NOT NULL
        AND p.v_today_date < to_date(e.value->>'disable', 'Mon DD, YYYY')
      )
      AND NOT EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'hidedays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = p.v_today_short
      )
      AND (
        NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
      AND (
        NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NOT NULL
        OR NULLIF(TRIM(COALESCE(e.value->>'showdays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'showdays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
  )
  SELECT
    v.task_name,
    v.completion_status,
    v.berry_value,
    af_get_stars_to_minutes(v.berry_value)::int AS mins_value,
    v.launch,
    v.url,
    v.web_game,
    v.chrome_page,
    v.video_sequence,
    v.playlist_id,
    v.total_questions,
    v.reward_id,
    v.easy,
    v.easydays,
    v.harddays,
    v.extremedays,
    v.block_outlines,
    v.is_checklist
  FROM visible v
  ORDER BY v.task_name;
$$;

GRANT EXECUTE ON FUNCTION af_get_tasks_bonus(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_tasks_photo_chores.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetPhotoChoreTasksRows.
--   app/src/main/java/com/talq2me/baerened/TrainerMapTaskMerge.kt  -  prepareFromDbStrict.

-- BaerenEd: Today's visible photo-chore rows from user_data.photo_chores (trainer map).
-- Same day filters as af_get_tasks_required (disable / hidedays / displayDays / showdays).
-- POST /rest/v1/rpc/af_get_tasks_photo_chores {"p_profile":"AM"}

CREATE OR REPLACE FUNCTION af_get_tasks_photo_chores(p_profile text)
RETURNS TABLE (
  task_name text,
  chore_id text,
  description text,
  reward_cash numeric,
  completion_status text,
  berry_value int,
  mins_value int,
  launch text,
  url text,
  web_game boolean,
  chrome_page boolean,
  video_sequence text,
  playlist_id text,
  total_questions int,
  reward_id text,
  easy boolean,
  easydays text,
  harddays text,
  extremedays text,
  block_outlines boolean,
  is_checklist boolean
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH params AS (
    SELECT
      COALESCE(ud.photo_chores, '{}'::jsonb) AS v_chores,
      lower(to_char((now() AT TIME ZONE 'America/Toronto'), 'Dy')) AS v_today_short,
      (now() AT TIME ZONE 'America/Toronto')::date AS v_today_date
    FROM (SELECT 1) AS _one
    LEFT JOIN user_data ud ON ud.profile = p_profile
  ),
  visible AS (
    SELECT
      COALESCE(NULLIF(TRIM(e.value->>'title'), ''), e.key::text) AS task_name,
      e.key::text AS chore_id,
      (e.value->>'description')::text AS description,
      COALESCE((e.value->>'rewardCash')::numeric, 0) AS reward_cash,
      COALESCE(e.value->>'status', 'incomplete')::text AS completion_status,
      COALESCE(NULLIF(TRIM(e.value->>'launch'), ''), 'chorePhoto') AS launch,
      NULLIF(TRIM(e.value->>'url'), '') AS url,
      CASE
        WHEN jsonb_typeof(e.value->'webGame') = 'boolean' THEN (e.value->>'webGame')::boolean
        WHEN lower(COALESCE(e.value->>'webGame', '')) IN ('true', '1') THEN true
        ELSE false
      END AS web_game
    FROM params p
    CROSS JOIN jsonb_each(p.v_chores) AS e(key, value)
    WHERE
      NOT (
        NULLIF(TRIM(COALESCE(e.value->>'disable', '')), '') IS NOT NULL
        AND to_date(e.value->>'disable', 'Mon DD, YYYY') IS NOT NULL
        AND p.v_today_date < to_date(e.value->>'disable', 'Mon DD, YYYY')
      )
      AND NOT EXISTS (
        SELECT 1
        FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'hidedays', ''), ' ', '')), ',')) AS d(day_token)
        WHERE d.day_token = p.v_today_short
      )
      AND (
        NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
      AND (
        NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NOT NULL
        OR NULLIF(TRIM(COALESCE(e.value->>'showdays', '')), '') IS NULL
        OR EXISTS (
          SELECT 1
          FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'showdays', ''), ' ', '')), ',')) AS d(day_token)
          WHERE d.day_token = p.v_today_short
        )
      )
  )
  SELECT
    v.task_name,
    v.chore_id,
    v.description,
    v.reward_cash,
    v.completion_status,
    0 AS berry_value,
    0 AS mins_value,
    v.launch,
    v.url,
    v.web_game,
    false AS chrome_page,
    NULL::text AS video_sequence,
    NULL::text AS playlist_id,
    NULL::int AS total_questions,
    NULL::text AS reward_id,
    false AS easy,
    NULL::text AS easydays,
    NULL::text AS harddays,
    NULL::text AS extremedays,
    false AS block_outlines,
    false AS is_checklist
  FROM visible v
  ORDER BY v.task_name;
$$;

GRANT EXECUTE ON FUNCTION af_get_tasks_photo_chores(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_battle_hub_counts.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetBattleHubCounts.
--   app/src/main/java/com/talq2me/baerened/BattleHubActivity.kt  -  hub counts.
--   SupabaseInterface.invokeAddRewardTime  -  fallback path reads hub after failed af_reward_time_add.

-- BaerenEd: Single JSON payload for Battle Hub (stars, berries, banked reward time, coins, pokemon, active reward expiry).
-- POST /rest/v1/rpc/af_get_battle_hub_counts {"p_profile":"AM"}

CREATE OR REPLACE FUNCTION af_get_battle_hub_counts(p_profile text)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT COALESCE(
    (
      SELECT jsonb_build_object(
        'possible_stars', COALESCE(ud.possible_stars, 0),
        'berries_earned', COALESCE(ud.berries_earned, 0),
        'banked_mins', COALESCE(ud.banked_mins, 0),
        'coins_earned', COALESCE(ud.coins_earned, 0),
        'pokemon_unlocked', COALESCE(ud.pokemon_unlocked, 0),
        'kid_bank_balance', COALESCE(ud.kid_bank_balance, 0),
        'reward_time_expiry', ud.reward_time_expiry,
        'prize_unlocked', ud.prize_unlocked
      )
      FROM user_data ud
      WHERE ud.profile = p_profile
    ),
    '{}'::jsonb
  );
$$;

GRANT EXECUTE ON FUNCTION af_get_battle_hub_counts(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_web_battle_state.sql
-- -----------------------------------------------------------------------------
-- Call site: web/index.html loadHub.
-- Whether this profile already finished a battle today, and how many practice tasks
-- were done at that moment. The web hub uses the difference to refill the power bar.

CREATE OR REPLACE FUNCTION af_web_battle_state(p_profile text)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_day date;
  v_baseline int;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  SELECT web_battle_day, COALESCE(web_battle_practice_baseline, 0)
    INTO v_day, v_baseline
  FROM user_data
  WHERE profile = v_profile;

  RETURN jsonb_build_object(
    'battleToday', v_day IS NOT NULL AND v_day = (NOW() AT TIME ZONE 'America/Toronto')::date,
    'practiceBaseline', COALESCE(v_baseline, 0)
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_web_battle_state(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_web_finish_battle.sql
-- -----------------------------------------------------------------------------
-- Call site: web/battle.js when the battle sequence ends.
-- Records today's Toronto date and the practice-task count already finished,
-- so the hub power bar starts again at zero.

CREATE OR REPLACE FUNCTION af_web_finish_battle(p_profile text, p_practice_done int)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  UPDATE user_data
  SET
    web_battle_day = (NOW() AT TIME ZONE 'America/Toronto')::date,
    web_battle_practice_baseline = GREATEST(COALESCE(p_practice_done, 0), 0),
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = v_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_web_finish_battle(text, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_user_data.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  downloadUserData ("af_get_user_data").
--   app/src/main/java/com/talq2me/baerened/UserDataRepository.kt  -  fetchUserData.

-- BaerenEd: af_get_user_data
-- (from af_data_access_rpcs.sql)

-- BaerenEd: RPC-only data access helpers (replace REST GET/PATCH on user_data, settings, devices, image_uploads).
-- Deploy after user_data / settings / devices / image_uploads tables exist.
-- Every function here is used by BaerenEd ([SupabaseInterface] and related) and/or BaerenLock (CloudSyncManager, DailyResetAndSyncManager).

-- -----------------------------------------------------------------------------
-- user_data reads
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION af_get_user_data(p_profile text)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT to_jsonb(ud.*)
  FROM user_data ud
  WHERE ud.profile = p_profile
  LIMIT 1;
$$;
GRANT EXECUTE ON FUNCTION af_get_user_data(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_reward_time_state.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenLock):
--   SupabaseInterface.fetchRewardTimeState — periodic UI poll + reward state refresh (no daily reset).

-- Minimal read for dumb-UI reward display: avoids shipping the full user_data row on a timer.
-- reward_mins_remaining is computed on the server (America/Toronto vs reward_time_expiry) so clients
-- do not depend on device clock or local timestamp parsing.

CREATE OR REPLACE FUNCTION af_get_reward_time_state(p_profile text)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT jsonb_build_object(
    'banked_mins', COALESCE(ud.banked_mins, 0),
    'reward_time_expiry', to_jsonb(to_char(ud.reward_time_expiry, 'YYYY-MM-DD HH24:MI:SS.MS')),
    'reward_mins_remaining',
      CASE
        WHEN ud.reward_time_expiry IS NOT NULL
          AND (ud.reward_time_expiry AT TIME ZONE 'America/Toronto') > CURRENT_TIMESTAMP
        THEN GREATEST(0, CEIL(
          EXTRACT(EPOCH FROM (
            (ud.reward_time_expiry AT TIME ZONE 'America/Toronto') - CURRENT_TIMESTAMP
          )) / 60.0
        ))::integer
        ELSE 0
      END,
    'reward_session_active',
      (ud.reward_time_expiry IS NOT NULL
        AND (ud.reward_time_expiry AT TIME ZONE 'America/Toronto') > CURRENT_TIMESTAMP)
  )
  FROM user_data ud
  WHERE ud.profile = p_profile
  LIMIT 1;
$$;

GRANT EXECUTE ON FUNCTION af_get_reward_time_state(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_user_last_reset.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo): none (timestamps come from af_get_user_data / sync flow).
-- BaerenEd: af_get_user_last_reset
-- (from af_data_access_rpcs.sql)

CREATE OR REPLACE FUNCTION af_get_user_last_reset(p_profile text)
RETURNS text
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT to_char(ud.last_reset, 'YYYY-MM-DD HH24:MI:SS.MS')
  FROM user_data ud
  WHERE ud.profile = p_profile
  LIMIT 1;
$$;
GRANT EXECUTE ON FUNCTION af_get_user_last_reset(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_user_last_updated.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo): none (timestamps come from af_get_user_data / sync flow).
-- BaerenEd: af_get_user_last_updated
-- (from af_data_access_rpcs.sql)

CREATE OR REPLACE FUNCTION af_get_user_last_updated(p_profile text)
RETURNS text
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT to_char(ud.last_updated, 'YYYY-MM-DD HH24:MI:SS.MS')
  FROM user_data ud
  WHERE ud.profile = p_profile
  LIMIT 1;
$$;
GRANT EXECUTE ON FUNCTION af_get_user_last_updated(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_insert_user_data_profile.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  ensureUserDataProfileExists (private) before reward time / add time / berries RPCs.

-- BaerenEd: af_insert_user_data_profile
-- (from af_data_access_rpcs.sql)

-- -----------------------------------------------------------------------------
-- user_data ensure / partial patch (no timestamp conflict logic)
-- -----------------------------------------------------------------------------

DROP FUNCTION IF EXISTS af_ensure_user_data_profile(text);

CREATE OR REPLACE FUNCTION af_insert_user_data_profile(p_profile text)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  INSERT INTO user_data (profile, banked_mins, last_updated)
  VALUES (p_profile, 0, (NOW() AT TIME ZONE 'America/Toronto'))
  ON CONFLICT (profile) DO NOTHING;
END;
$$;
GRANT EXECUTE ON FUNCTION af_insert_user_data_profile(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_upsert_user_data_columns.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt - upsertUserDataColumns -> RPC af_upsert_user_data_columns.
--   SupabaseInterface.invokeAddRewardTime - fallback only (when af_reward_time_add RPC fails).

-- BaerenEd: af_upsert_user_data_columns

-- Removed af_upload_user_data (full-row upload); use af_upsert_user_data_columns and task RPCs.
DROP FUNCTION IF EXISTS af_upload_user_data(jsonb);

CREATE OR REPLACE FUNCTION af_upsert_user_data_columns(p_profile text, p_columns jsonb)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  UPDATE user_data SET
    last_reset = CASE WHEN p_columns ? 'last_reset' AND NULLIF(trim(p_columns->>'last_reset'), '') IS NOT NULL
      THEN (p_columns->>'last_reset')::timestamp(3) ELSE last_reset END,
    last_updated = CASE WHEN p_columns ? 'last_updated' AND NULLIF(trim(p_columns->>'last_updated'), '') IS NOT NULL
      THEN (p_columns->>'last_updated')::timestamp(3) ELSE last_updated END,
    required_tasks = CASE WHEN p_columns ? 'required_tasks' THEN (p_columns->'required_tasks')::jsonb ELSE required_tasks END,
    practice_tasks = CASE WHEN p_columns ? 'practice_tasks' THEN (p_columns->'practice_tasks')::jsonb ELSE practice_tasks END,
    bonus_tasks = CASE WHEN p_columns ? 'bonus_tasks' THEN (p_columns->'bonus_tasks')::jsonb ELSE bonus_tasks END,
    checklist_items = CASE WHEN p_columns ? 'checklist_items' THEN (p_columns->'checklist_items')::jsonb ELSE checklist_items END,
    possible_stars = CASE WHEN p_columns ? 'possible_stars' THEN (p_columns->>'possible_stars')::int ELSE possible_stars END,
    banked_mins = CASE WHEN p_columns ? 'banked_mins' THEN (p_columns->>'banked_mins')::int ELSE banked_mins END,
    berries_earned = CASE WHEN p_columns ? 'berries_earned' THEN (p_columns->>'berries_earned')::int ELSE berries_earned END,
    coins_earned = CASE WHEN p_columns ? 'coins_earned' THEN (p_columns->>'coins_earned')::int ELSE coins_earned END,
    kid_bank_balance = CASE WHEN p_columns ? 'kid_bank_balance' AND jsonb_typeof(p_columns->'kid_bank_balance') <> 'null'
      THEN (p_columns->>'kid_bank_balance')::numeric ELSE kid_bank_balance END,
    last_coins_payout_at = CASE WHEN p_columns ? 'last_coins_payout_at' AND NULLIF(trim(p_columns->>'last_coins_payout_at'), '') IS NOT NULL
      THEN (p_columns->>'last_coins_payout_at')::timestamp(3)
      WHEN p_columns ? 'last_coins_payout_at' AND NULLIF(trim(p_columns->>'last_coins_payout_at'), '') IS NULL THEN NULL
      ELSE last_coins_payout_at END,
    chores = CASE WHEN p_columns ? 'chores' THEN (p_columns->'chores')::jsonb ELSE chores END,
    photo_chores = CASE WHEN p_columns ? 'photo_chores' THEN (p_columns->'photo_chores')::jsonb ELSE photo_chores END,
    pokemon_unlocked = CASE WHEN p_columns ? 'pokemon_unlocked' THEN (p_columns->>'pokemon_unlocked')::int ELSE pokemon_unlocked END,
    game_indices = CASE WHEN p_columns ? 'game_indices' THEN (p_columns->'game_indices')::jsonb ELSE game_indices END,
    reward_time_expiry = CASE WHEN p_columns ? 'reward_time_expiry' AND NULLIF(trim(p_columns->>'reward_time_expiry'), '') IS NOT NULL
      THEN (p_columns->>'reward_time_expiry')::timestamp(3)
      WHEN p_columns ? 'reward_time_expiry' AND NULLIF(trim(p_columns->>'reward_time_expiry'), '') IS NULL THEN NULL
      ELSE reward_time_expiry END,
    reward_apps = CASE WHEN p_columns ? 'reward_apps' THEN p_columns->>'reward_apps' ELSE reward_apps END,
    blacklisted_apps = CASE WHEN p_columns ? 'blacklisted_apps' THEN p_columns->>'blacklisted_apps' ELSE blacklisted_apps END,
    white_listed_apps = CASE WHEN p_columns ? 'white_listed_apps' THEN p_columns->>'white_listed_apps' ELSE white_listed_apps END
  WHERE profile = p_profile;
END;
$$;
GRANT EXECUTE ON FUNCTION af_upsert_user_data_columns(text, jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_settings_row.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetSettingsRow.
--   app/src/main/java/com/talq2me/baerened/SettingsManager.kt  -  loadSettingsFromCloud / related.

-- BaerenEd: af_get_settings_row
-- (from af_data_access_rpcs.sql)

-- -----------------------------------------------------------------------------
-- settings (id = 1)
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION af_get_settings_row()
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT to_jsonb(s.*)
  FROM settings s
  WHERE s.id = 1
  LIMIT 1;
$$;
GRANT EXECUTE ON FUNCTION af_get_settings_row() TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_settings_last_updated.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo): none (settings row via af_get_settings_row).
-- BaerenEd: af_get_settings_last_updated
-- (from af_data_access_rpcs.sql)

CREATE OR REPLACE FUNCTION af_get_settings_last_updated()
RETURNS text
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT to_char(s.last_updated, 'YYYY-MM-DD HH24:MI:SS.MS')
  FROM settings s
  WHERE s.id = 1
  LIMIT 1;
$$;
GRANT EXECUTE ON FUNCTION af_get_settings_last_updated() TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_upsert_settings_row.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, BaerenLock):
--   SupabaseInterface.kt - saveSettingsToCloud / af_upsert_settings_row RPC
--   reports/banked_time.html - parent audio monitor settings

-- BaerenEd: af_upsert_settings_row

CREATE OR REPLACE FUNCTION af_upsert_settings_row(
    p_parent_email text,
    p_pin text,
    p_aggressive_cleanup boolean DEFAULT NULL,
    p_reward_audio_monitor_enabled boolean DEFAULT NULL,
    p_reward_audio_loudness_threshold integer DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  UPDATE settings SET
    parent_email = COALESCE(p_parent_email, parent_email),
    pin = COALESCE(p_pin, pin),
    aggressive_cleanup = CASE WHEN p_aggressive_cleanup IS NULL THEN aggressive_cleanup ELSE p_aggressive_cleanup END,
    reward_audio_monitor_enabled = CASE
        WHEN p_reward_audio_monitor_enabled IS NULL THEN reward_audio_monitor_enabled
        ELSE p_reward_audio_monitor_enabled
    END,
    reward_audio_loudness_threshold = CASE
        WHEN p_reward_audio_loudness_threshold IS NULL THEN reward_audio_loudness_threshold
        ELSE p_reward_audio_loudness_threshold
    END,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE id = 1;

  IF NOT FOUND THEN
    INSERT INTO settings (
        id,
        parent_email,
        pin,
        aggressive_cleanup,
        reward_audio_monitor_enabled,
        reward_audio_loudness_threshold,
        last_updated
    )
    VALUES (
        1,
        COALESCE(p_parent_email, ''),
        COALESCE(p_pin, ''),
        COALESCE(p_aggressive_cleanup, true),
        COALESCE(p_reward_audio_monitor_enabled, true),
        COALESCE(p_reward_audio_loudness_threshold, 75),
        (NOW() AT TIME ZONE 'America/Toronto')
    )
    ON CONFLICT (id) DO UPDATE SET
      parent_email = EXCLUDED.parent_email,
      pin = EXCLUDED.pin,
      aggressive_cleanup = EXCLUDED.aggressive_cleanup,
      reward_audio_monitor_enabled = EXCLUDED.reward_audio_monitor_enabled,
      reward_audio_loudness_threshold = EXCLUDED.reward_audio_loudness_threshold,
      last_updated = EXCLUDED.last_updated;
  END IF;
END;
$$;

DROP FUNCTION IF EXISTS af_upsert_settings_row(text, text, boolean);

GRANT EXECUTE ON FUNCTION af_upsert_settings_row(text, text, boolean, boolean, integer) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_device_row.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetDeviceRow.
--   app/src/main/java/com/talq2me/baerened/SettingsManager.kt  -  device row reads.

-- BaerenEd: af_get_device_row
-- (from af_data_access_rpcs.sql)

-- -----------------------------------------------------------------------------
-- devices
-- -----------------------------------------------------------------------------

-- Full devices row as jsonb (includes BaerenLock columns when present on the table:
-- baerenlock_health_status, baerenlock_health_issues, baerenlock_last_health_check).

CREATE OR REPLACE FUNCTION af_get_device_row(p_device_id text)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT to_jsonb(d.*)
  FROM devices d
  WHERE d.device_id = p_device_id
  LIMIT 1;
$$;
GRANT EXECUTE ON FUNCTION af_get_device_row(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_upsert_device.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpsertDevice.
--   app/src/main/java/com/talq2me/baerened/SettingsManager.kt  -  sync device / active profile.

-- BaerenEd: af_upsert_device
-- (from af_data_access_rpcs.sql)

-- Profile sync: pass p_apply_baerenlock_health = false (default). Updates device_name, active_profile, last_updated;
-- preserves BaerenLock health columns on conflict.
-- BaerenLock health sync: pass p_apply_baerenlock_health = true with health fields; on conflict updates device_name and
-- health columns only (preserves last_updated and active_profile). Use explicit null for p_baerenlock_health_issues to clear it.
DROP FUNCTION IF EXISTS af_upsert_device(text, text, text, text);

CREATE OR REPLACE FUNCTION af_upsert_device(
  p_device_id text,
  p_device_name text,
  p_active_profile text,
  p_last_updated text DEFAULT NULL,
  p_baerenlock_health_status text DEFAULT NULL,
  p_baerenlock_health_issues text DEFAULT NULL,
  p_baerenlock_last_health_check text DEFAULT NULL,
  p_apply_baerenlock_health boolean DEFAULT false
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_ts timestamp(3);
  v_hc_ts timestamp(3);
BEGIN
  BEGIN
    v_ts := NULLIF(trim(COALESCE(p_last_updated, '')), '')::timestamp(3);
  EXCEPTION WHEN OTHERS THEN
    v_ts := (NOW() AT TIME ZONE 'America/Toronto');
  END;
  IF v_ts IS NULL THEN
    v_ts := (NOW() AT TIME ZONE 'America/Toronto');
  END IF;

  v_hc_ts := NULL;
  IF p_apply_baerenlock_health THEN
    BEGIN
      v_hc_ts := NULLIF(trim(COALESCE(p_baerenlock_last_health_check, '')), '')::timestamp(3);
    EXCEPTION WHEN OTHERS THEN
      v_hc_ts := (NOW() AT TIME ZONE 'America/Toronto');
    END;
    IF v_hc_ts IS NULL THEN
      v_hc_ts := (NOW() AT TIME ZONE 'America/Toronto');
    END IF;
  END IF;

  INSERT INTO devices (
    device_id,
    device_name,
    active_profile,
    last_updated,
    baerenlock_health_status,
    baerenlock_health_issues,
    baerenlock_last_health_check
  )
  VALUES (
    p_device_id,
    p_device_name,
    p_active_profile,
    v_ts,
    CASE WHEN p_apply_baerenlock_health THEN p_baerenlock_health_status ELSE NULL END,
    CASE WHEN p_apply_baerenlock_health THEN p_baerenlock_health_issues ELSE NULL END,
    CASE WHEN p_apply_baerenlock_health THEN v_hc_ts ELSE NULL END
  )
  ON CONFLICT (device_id) DO UPDATE SET
    device_name = EXCLUDED.device_name,
    active_profile = CASE
      WHEN p_apply_baerenlock_health THEN devices.active_profile
      ELSE EXCLUDED.active_profile
    END,
    last_updated = CASE
      WHEN p_apply_baerenlock_health THEN devices.last_updated
      ELSE EXCLUDED.last_updated
    END,
    baerenlock_health_status = CASE
      WHEN p_apply_baerenlock_health THEN EXCLUDED.baerenlock_health_status
      ELSE devices.baerenlock_health_status
    END,
    baerenlock_health_issues = CASE
      WHEN p_apply_baerenlock_health THEN EXCLUDED.baerenlock_health_issues
      ELSE devices.baerenlock_health_issues
    END,
    baerenlock_last_health_check = CASE
      WHEN p_apply_baerenlock_health THEN EXCLUDED.baerenlock_last_health_check
      ELSE devices.baerenlock_last_health_check
    END;
END;
$$;
GRANT EXECUTE ON FUNCTION af_upsert_device(text, text, text, text, text, text, text, boolean) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_reading_word_list.sql
-- -----------------------------------------------------------------------------
-- Call site: af_reading_passages_today, af_list_unscored_reading, af_score_reading_audio.
-- A word is a whitespace token with punctuation trimmed from both ends.
-- Case is folded. Apostrophes and accents inside a word stay.

CREATE OR REPLACE FUNCTION af_reading_language(p_language text)
RETURNS text
LANGUAGE plpgsql
IMMUTABLE
AS $$
DECLARE
  v text := lower(btrim(COALESCE(p_language, '')));
BEGIN
  IF v IN ('en', 'eng', 'english') THEN
    RETURN 'en';
  END IF;
  IF v IN ('fr', 'fre', 'french') THEN
    RETURN 'fr';
  END IF;
  RAISE EXCEPTION 'Invalid language: %', p_language;
END;
$$;

GRANT EXECUTE ON FUNCTION af_reading_language(text) TO anon, authenticated, service_role;

CREATE OR REPLACE FUNCTION af_reading_word_list(p_text text)
RETURNS text[]
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT COALESCE(
    (
      SELECT array_agg(word ORDER BY ord)
      FROM (
        SELECT ord,
               regexp_replace(lower(token), '^[^[:alnum:]]+|[^[:alnum:]]+$', '', 'g') AS word
        FROM regexp_split_to_table(COALESCE(p_text, ''), E'\\s+') WITH ORDINALITY AS s(token, ord)
      ) cleaned
      WHERE word <> ''
    ),
    ARRAY[]::text[]
  );
$$;

GRANT EXECUTE ON FUNCTION af_reading_word_list(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_lesson_content_key.sql
-- -----------------------------------------------------------------------------
-- Content fingerprint for lesson-gated required tasks.
-- After 2 completions on the same fingerprint, af_mark_lesson_passed stores
-- this key in user_data.game_indices under lesson_passed_<launch>. Daily reset
-- / config merge restores status=complete while the key still matches.
-- FamilyChecker/Grok reupload (new file=, new reading_passages, or new chore
-- sentence) changes the key so the task comes back.

CREATE OR REPLACE FUNCTION af_lesson_content_key(
  p_profile text,
  p_launch text,
  p_url text DEFAULT NULL
)
RETURNS text
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_launch text := btrim(COALESCE(p_launch, ''));
  v_url text := COALESCE(p_url, '');
  v_file text;
  v_chore text;
  v_lang text;
  v_hash text;
BEGIN
  IF v_launch = '' THEN
    RETURN NULL;
  END IF;

  IF v_launch = 'readAloud' THEN
    v_lang := COALESCE(
      NULLIF(lower((regexp_match(v_url, '[?&]lang=([^&]+)'))[1]), ''),
      'en'
    );
    BEGIN
      v_lang := af_reading_language(v_lang);
    EXCEPTION WHEN OTHERS THEN
      v_lang := 'en';
    END;

    SELECT md5(string_agg(p.text, E'\n' ORDER BY p.sort_order, p.id))
      INTO v_hash
    FROM reading_passages p
    WHERE p.profile = v_profile
      AND p.language = v_lang
      AND p.enabled;

    RETURN NULLIF(v_hash, '');
  END IF;

  IF v_launch IN ('ufliWordChains', 'ufliIrregularWords') THEN
    -- Only pinned lessons (file= in the assignment URL) stay complete across days.
    -- Rotate-all profiles keep the normal daily reset so the next index lesson appears.
    v_file := NULLIF((regexp_match(v_url, '[?&]file=([^&]+)'))[1], '');
    IF v_file IS NOT NULL THEN
      RETURN 'file:' || lower(v_file);
    END IF;
    RETURN NULL;
  END IF;

  IF v_launch LIKE 'choreUfliSentence%' THEN
    v_chore := NULLIF((regexp_match(v_url, '[?&]choreId=([^&]+)'))[1], '');
    IF v_chore IS NOT NULL THEN
      RETURN 'chore:' || lower(v_chore) || ':' || md5(v_url);
    END IF;
    RETURN 'url:' || md5(v_url);
  END IF;

  RETURN NULL;
END;
$$;

GRANT EXECUTE ON FUNCTION af_lesson_content_key(text, text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_mark_lesson_passed.sql
-- -----------------------------------------------------------------------------
-- Record one successful completion toward the lesson-gate threshold.
-- After 2 completions on the same content fingerprint, stamps
-- game_indices.lesson_passed_<launch> so daily reset keeps the task complete
-- (and the Required map can hide it) until FamilyChecker/Grok changes content.
--
-- game_indices keys:
--   lesson_pass_key_<launch>   = content key currently being counted
--   lesson_pass_count_<launch> = completions for that key (1 or 2+)
--   lesson_passed_<launch>     = content key once count >= 2

CREATE OR REPLACE FUNCTION af_mark_lesson_passed(
  p_profile text,
  p_launch text,
  p_url text DEFAULT NULL
)
RETURNS text
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_launch text := btrim(COALESCE(p_launch, ''));
  v_key text;
  v_prev_key text;
  v_count int;
  v_gi jsonb;
  v_pass_key text;
  v_count_key text;
  v_passed_key text;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') OR v_launch = '' THEN
    RETURN NULL;
  END IF;

  v_key := af_lesson_content_key(v_profile, v_launch, p_url);
  IF v_key IS NULL OR btrim(v_key) = '' THEN
    RETURN NULL;
  END IF;

  v_pass_key := 'lesson_pass_key_' || v_launch;
  v_count_key := 'lesson_pass_count_' || v_launch;
  v_passed_key := 'lesson_passed_' || v_launch;

  SELECT COALESCE(game_indices, '{}'::jsonb) INTO v_gi
  FROM user_data
  WHERE profile = v_profile;

  v_prev_key := NULLIF(v_gi->>v_pass_key, '');
  IF v_prev_key IS NOT DISTINCT FROM v_key THEN
    v_count := COALESCE(NULLIF(v_gi->>v_count_key, '')::int, 0) + 1;
  ELSE
    v_count := 1;
  END IF;

  v_gi := v_gi
    || jsonb_build_object(
      v_pass_key, v_key,
      v_count_key, v_count
    );

  IF v_count >= 2 THEN
    v_gi := v_gi || jsonb_build_object(v_passed_key, v_key);
  ELSE
    v_gi := v_gi - v_passed_key;
  END IF;

  UPDATE user_data
  SET game_indices = v_gi,
      last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = v_profile;

  RETURN v_key;
END;
$$;

GRANT EXECUTE ON FUNCTION af_mark_lesson_passed(text, text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_reading_passages_today.sql
-- -----------------------------------------------------------------------------
-- Call site: app/src/main/assets/html/readAloud.html when the game opens.
-- Pins today's passages for this profile and language, then returns them.
-- A second open on the same Toronto date returns the same set.
-- Does not advance the cursor. af_enqueue_reading_audio_review does that
-- after every passage for the day has a recording.

CREATE OR REPLACE FUNCTION af_reading_passages_today(
  p_profile text,
  p_language text,
  p_count int DEFAULT 2
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_language text := af_reading_language(p_language);
  v_count int := GREATEST(COALESCE(p_count, 2), 1);
  v_today date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  v_day text := to_char(v_today, 'YYYY-MM-DD');
  v_key text := 'readAloud_' || v_language;
  v_bank int;
  v_cursor int := 0;
  v_ids bigint[];
  v_rows jsonb;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  SELECT passage_ids INTO v_ids
  FROM reading_days
  WHERE profile = v_profile
    AND day = v_today
    AND language = v_language;

  IF v_ids IS NULL THEN
    SELECT count(*) INTO v_bank
    FROM reading_passages
    WHERE profile = v_profile
      AND language = v_language
      AND enabled;

    IF v_bank < 1 THEN
      RETURN jsonb_build_object(
        'day', v_day,
        'language', v_language,
        'passages', '[]'::jsonb
      );
    END IF;

    v_count := LEAST(v_count, v_bank);

    SELECT COALESCE((game_indices->>v_key)::int, 0)
      INTO v_cursor
    FROM user_data
    WHERE profile = v_profile;

    IF v_cursor IS NULL OR v_cursor < 0 THEN
      v_cursor := 0;
    END IF;
    v_cursor := v_cursor % v_bank;

    SELECT array_agg(picked.id ORDER BY picked.n)
      INTO v_ids
    FROM (
      SELECT p.id, gs.n
      FROM generate_series(0, v_count - 1) AS gs(n)
      JOIN LATERAL (
        SELECT id
        FROM reading_passages
        WHERE profile = v_profile
          AND language = v_language
          AND enabled
        ORDER BY sort_order, id
        OFFSET (v_cursor + gs.n) % v_bank
        LIMIT 1
      ) p ON true
    ) picked;

    INSERT INTO reading_days (profile, day, language, passage_ids)
    VALUES (v_profile, v_today, v_language, v_ids)
    ON CONFLICT (profile, day, language) DO NOTHING;

    SELECT passage_ids INTO v_ids
    FROM reading_days
    WHERE profile = v_profile
      AND day = v_today
      AND language = v_language;
  END IF;

  SELECT COALESCE(jsonb_agg(jsonb_build_object(
           'id', p.id,
           'text', p.text,
           'words', to_jsonb(af_reading_word_list(p.text)),
           'recorded', EXISTS (
             SELECT 1
             FROM image_uploads iu
             WHERE iu.profile = v_profile
               AND iu.task = 'readAloud_' || v_language || '_' || p.id || '_' || v_day
               AND iu.image LIKE 'data:audio%'
           )
         ) ORDER BY u.ord), '[]'::jsonb)
    INTO v_rows
  FROM unnest(v_ids) WITH ORDINALITY AS u(pid, ord)
  JOIN reading_passages p ON p.id = u.pid;

  RETURN jsonb_build_object(
    'day', v_day,
    'language', v_language,
    'passages', COALESCE(v_rows, '[]'::jsonb)
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_reading_passages_today(text, text, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_enqueue_reading_audio_review.sql
-- -----------------------------------------------------------------------------
-- Call site: readAloud.html after the last clip for the day is stored.
-- Authorization: Bearer token is Vault secret reading_audio_webhook_bearer (no "Bearer " prefix).
-- Posts to the shared Grok bot webhook (same destination as spelling and EduSiteChecker).
-- kind=readAloud tells the bot to score audio instead of photos.
-- Body: {"profile","language","date","kind":"readAloud"}

DROP FUNCTION IF EXISTS af_enqueue_reading_audio_review(text, text, date, boolean);

CREATE OR REPLACE FUNCTION af_enqueue_reading_audio_review(
  p_profile text,
  p_language text,
  p_date date DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_language text;
  v_date date := COALESCE(p_date, (NOW() AT TIME ZONE 'America/Toronto')::date);
  v_day text;
  v_key text;
  v_guard text;
  v_ids bigint[];
  v_tasks text[];
  v_count int;
  v_unscored int;
  v_bank int;
  v_cursor int;
  v_next int;
  v_token text;
  v_body text;
  v_claimed int;
  v_status int;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  v_language := af_reading_language(p_language);
  v_day := to_char(v_date, 'YYYY-MM-DD');
  v_key := 'readAloud_' || v_language;
  v_guard := '_readAloudAdvancedOn_' || v_language;

  SELECT passage_ids INTO v_ids
  FROM reading_days
  WHERE profile = v_profile
    AND day = v_date
    AND language = v_language;

  IF v_ids IS NULL OR cardinality(v_ids) < 1 THEN
    RETURN;
  END IF;

  SELECT array_agg('readAloud_' || v_language || '_' || pid || '_' || v_day ORDER BY ord)
    INTO v_tasks
  FROM unnest(v_ids) WITH ORDINALITY AS u(pid, ord);

  SELECT count(*) INTO v_count
  FROM image_uploads
  WHERE profile = v_profile
    AND task = ANY (v_tasks);

  IF v_count < cardinality(v_ids) THEN
    RETURN;
  END IF;

  SELECT count(*) INTO v_bank
  FROM reading_passages
  WHERE profile = v_profile
    AND language = v_language
    AND enabled;

  IF v_bank > 0 THEN
    SELECT COALESCE((game_indices->>v_key)::int, 0)
      INTO v_cursor
    FROM user_data
    WHERE profile = v_profile;

    IF v_cursor IS NULL OR v_cursor < 0 THEN
      v_cursor := 0;
    END IF;
    v_next := (v_cursor + cardinality(v_ids)) % v_bank;

    UPDATE user_data
    SET game_indices = jsonb_set(
          jsonb_set(COALESCE(game_indices, '{}'::jsonb), ARRAY[v_key], to_jsonb(v_next), true),
          ARRAY[v_guard], to_jsonb(v_day), true
        ),
        last_updated = (NOW() AT TIME ZONE 'America/Toronto')
    WHERE profile = v_profile
      AND COALESCE(game_indices->>v_guard, '') IS DISTINCT FROM v_day;
  END IF;

  SELECT count(*) INTO v_unscored
  FROM image_uploads
  WHERE profile = v_profile
    AND task = ANY (v_tasks)
    AND words_correct IS NULL;

  INSERT INTO reading_audio_reviews (profile, review_date, language, status, webhook_sent)
  VALUES (v_profile, v_date, v_language, 'incomplete', false)
  ON CONFLICT (profile, review_date, language) DO NOTHING;

  IF v_unscored = 0 THEN
    UPDATE reading_audio_reviews
    SET status = 'complete'
    WHERE profile = v_profile
      AND review_date = v_date
      AND language = v_language;
    RETURN;
  END IF;

  UPDATE reading_audio_reviews r
  SET webhook_sent = false,
      webhook_sent_at = NULL,
      status = 'incomplete'
  WHERE r.profile = v_profile
    AND r.review_date = v_date
    AND r.language = v_language
    AND r.webhook_sent = true
    AND EXISTS (
      SELECT 1
      FROM image_uploads iu
      WHERE iu.profile = v_profile
        AND iu.task = ANY (v_tasks)
        AND r.webhook_sent_at IS NOT NULL
        AND iu.capture_date_time > r.webhook_sent_at
    );

  SELECT decrypted_secret INTO v_token
  FROM vault.decrypted_secrets
  WHERE name = 'reading_audio_webhook_bearer'
  LIMIT 1;

  IF v_token IS NULL OR btrim(v_token) = '' THEN
    RAISE WARNING 'reading_audio_webhook_bearer not configured in Supabase Vault';
    RETURN;
  END IF;

  UPDATE reading_audio_reviews
  SET webhook_sent = true,
      webhook_sent_at = (NOW() AT TIME ZONE 'America/Toronto'),
      status = 'incomplete'
  WHERE profile = v_profile
    AND review_date = v_date
    AND language = v_language
    AND webhook_sent = false;

  GET DIAGNOSTICS v_claimed = ROW_COUNT;
  IF v_claimed = 0 THEN
    RETURN;
  END IF;

  v_body := jsonb_build_object(
    'profile', v_profile,
    'language', v_language,
    'date', v_day,
    'kind', 'readAloud'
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
    UPDATE reading_audio_reviews
    SET webhook_sent = false,
        webhook_sent_at = NULL
    WHERE profile = v_profile
      AND review_date = v_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'reading audio webhook request failed: %', SQLERRM;
    RETURN;
  END;

  IF v_status IS NULL OR v_status < 200 OR v_status >= 300 THEN
    UPDATE reading_audio_reviews
    SET webhook_sent = false,
        webhook_sent_at = NULL
    WHERE profile = v_profile
      AND review_date = v_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'reading audio webhook returned status %', COALESCE(v_status, -1);
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_enqueue_reading_audio_review(text, text, date) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_list_unscored_reading.sql
-- -----------------------------------------------------------------------------
-- Call site: the Grok read-aloud automation.
-- Returns today's unscored clips for one profile and language.
-- audio is the data URL stored on image_uploads.
-- words is the passage split on whitespace, with punctuation trimmed and case folded.
-- A clip that was scored and then re-recorded comes back here because the new upload clears its score.

CREATE OR REPLACE FUNCTION af_list_unscored_reading(
  p_profile text,
  p_language text,
  p_date date DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_language text;
  v_date date := COALESCE(p_date, (NOW() AT TIME ZONE 'America/Toronto')::date);
  v_day text;
  v_ids bigint[];
  v_rows jsonb;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  v_language := af_reading_language(p_language);
  v_day := to_char(v_date, 'YYYY-MM-DD');

  SELECT passage_ids INTO v_ids
  FROM reading_days
  WHERE profile = v_profile
    AND day = v_date
    AND language = v_language;

  IF v_ids IS NULL THEN
    RETURN '[]'::jsonb;
  END IF;

  SELECT COALESCE(jsonb_agg(jsonb_build_object(
           'id', iu.id,
           'passage_id', p.id,
           'text', p.text,
           'words', to_jsonb(af_reading_word_list(p.text)),
           'language', v_language,
           'date', v_day,
           'audio', iu.image
         ) ORDER BY u.ord), '[]'::jsonb)
    INTO v_rows
  FROM unnest(v_ids) WITH ORDINALITY AS u(pid, ord)
  JOIN reading_passages p ON p.id = u.pid
  JOIN image_uploads iu
    ON iu.profile = v_profile
   AND iu.task = 'readAloud_' || v_language || '_' || u.pid || '_' || v_day
   AND iu.words_correct IS NULL;

  RETURN COALESCE(v_rows, '[]'::jsonb);
END;
$$;

GRANT EXECUTE ON FUNCTION af_list_unscored_reading(text, text, date) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_score_reading_audio.sql
-- -----------------------------------------------------------------------------
-- Call site: the Grok read-aloud automation, after it has listened to each clip.
-- p_scores is a JSON array of:
--   {"id": <image_uploads.id>, "words_correct": <int>, "missed_words": ["word", ...]}
-- words_total is taken from the passage (whitespace tokens, punctuation trimmed).
-- A sent words_total is ignored so the denominator stays the passage length.
-- words_correct is how many of those passage words the child said.
-- Extra words the child added do not change the total.
-- missed_words lists the expected words that were omitted or said wrong.
-- When every clip for the day is scored and the kid got at least 80% of the
-- words right overall, marks the required "read aloud" task complete (pass
-- count / lesson_passed stamp is owned by af_update_tasks_required).
-- Returns how many clips were scored.

CREATE OR REPLACE FUNCTION af_score_reading_audio(p_scores jsonb)
RETURNS int
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_item jsonb;
  v_i int;
  v_id bigint;
  v_task text;
  v_profile text;
  v_text text;
  v_passage_id bigint;
  v_words text[];
  v_total int;
  v_correct int;
  v_missed jsonb;
  v_language text;
  v_date date;
  v_day text;
  v_ids bigint[];
  v_tasks text[];
  v_unscored int;
  v_have int;
  v_updated int := 0;
  v_sum_correct int;
  v_sum_total int;
  v_title text;
  v_url text;
  v_pass_ratio numeric := 0.8;
BEGIN
  IF p_scores IS NULL OR jsonb_typeof(p_scores) <> 'array' THEN
    RAISE EXCEPTION 'p_scores must be a JSON array';
  END IF;

  FOR v_i IN 0 .. jsonb_array_length(p_scores) - 1 LOOP
    v_item := p_scores -> v_i;
    IF NULLIF(btrim(v_item->>'id'), '') IS NULL THEN
      RAISE EXCEPTION 'Each score needs an id';
    END IF;
    v_id := (v_item->>'id')::bigint;

    SELECT iu.task, iu.profile
      INTO v_task, v_profile
    FROM image_uploads iu
    WHERE iu.id = v_id;

    IF v_task IS NULL OR v_task !~ '^readAloud_(en|fr)_[0-9]+_[0-9]{4}-[0-9]{2}-[0-9]{2}$' THEN
      RAISE EXCEPTION 'Not a read-aloud clip: %', v_id;
    END IF;

    v_passage_id := (substring(v_task from 'readAloud_[a-z]+_([0-9]+)_'))::bigint;
    SELECT p.text INTO v_text
    FROM reading_passages p
    WHERE p.id = v_passage_id;

    v_words := af_reading_word_list(v_text);
    v_total := COALESCE(array_length(v_words, 1), 0);
    v_missed := v_item -> 'missed_words';
    IF v_missed IS NULL OR jsonb_typeof(v_missed) <> 'array' THEN
      v_missed := '[]'::jsonb;
    END IF;

    IF NULLIF(btrim(v_item->>'words_correct'), '') IS NULL THEN
      v_correct := v_total - jsonb_array_length(v_missed);
    ELSE
      v_correct := (v_item->>'words_correct')::int;
    END IF;
    IF v_correct < 0 THEN
      v_correct := 0;
    END IF;
    IF v_correct > v_total THEN
      v_correct := v_total;
    END IF;

    UPDATE image_uploads
    SET words_correct = v_correct,
        words_total = v_total,
        missed_words = v_missed
    WHERE id = v_id;

    v_updated := v_updated + 1;
    v_language := substring(v_task from '^readAloud_(en|fr)_');
    v_day := substring(v_task from '[0-9]{4}-[0-9]{2}-[0-9]{2}$');
    v_date := v_day::date;

    SELECT passage_ids INTO v_ids
    FROM reading_days
    WHERE profile = v_profile
      AND day = v_date
      AND language = v_language;

    IF v_ids IS NOT NULL AND cardinality(v_ids) > 0 THEN
      SELECT array_agg('readAloud_' || v_language || '_' || pid || '_' || v_day)
        INTO v_tasks
      FROM unnest(v_ids) AS pid;

      SELECT count(*) FILTER (WHERE words_correct IS NULL), count(*),
             COALESCE(SUM(words_correct), 0), COALESCE(SUM(words_total), 0)
        INTO v_unscored, v_have, v_sum_correct, v_sum_total
      FROM image_uploads
      WHERE profile = v_profile
        AND task = ANY (v_tasks);

      IF v_have >= cardinality(v_ids) AND v_unscored = 0 THEN
        UPDATE reading_audio_reviews
        SET status = 'complete'
        WHERE profile = v_profile
          AND review_date = v_date
          AND language = v_language;

        IF v_sum_total > 0
           AND (v_sum_correct::numeric / v_sum_total::numeric) >= v_pass_ratio THEN
          FOR v_title, v_url IN
            SELECT wa.title, wa.url
            FROM web_assignments wa
            WHERE wa.profile = v_profile
              AND wa.section = 'required'
              AND wa.launch = 'readAloud'
              AND COALESCE(wa.enabled, true)
          LOOP
            PERFORM af_update_tasks_required(
              v_profile,
              v_title,
              'complete',
              v_sum_correct,
              GREATEST(v_sum_total - v_sum_correct, 0),
              v_sum_total
            );
            -- Pass count / lesson stamp is handled inside af_update_tasks_required
            -- on incomplete→complete only (needs 2 kid completions for the same content).
          END LOOP;

          -- Also complete from user_data titles when schedule titles differ.
          FOR v_title IN
            SELECT e.key
            FROM user_data ud
            CROSS JOIN LATERAL jsonb_each(COALESCE(ud.required_tasks, '{}'::jsonb)) AS e(key, value)
            WHERE ud.profile = v_profile
              AND e.value->>'launch' = 'readAloud'
              AND COALESCE(e.value->>'status', 'incomplete') IS DISTINCT FROM 'complete'
          LOOP
            PERFORM af_update_tasks_required(
              v_profile,
              v_title,
              'complete',
              v_sum_correct,
              GREATEST(v_sum_total - v_sum_correct, 0),
              v_sum_total
            );
          END LOOP;
        END IF;
      END IF;
    END IF;
  END LOOP;

  RETURN v_updated;
END;
$$;

GRANT EXECUTE ON FUNCTION af_score_reading_audio(jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_upsert_image_upload.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpsertImageUpload.
--   app/src/main/java/com/talq2me/baerened/SpellingOCRActivity.kt  -  spelling image upload.
--   app/src/main/java/com/talq2me/baerened/WebGameActivity.kt  -  JS bridge image upload.

-- BaerenEd: af_upsert_image_upload
-- (from af_data_access_rpcs.sql)

-- -----------------------------------------------------------------------------
-- image_uploads
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION af_upsert_image_upload(p_profile text, p_task text, p_image text)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  INSERT INTO image_uploads (profile, task, image)
  VALUES (p_profile, p_task, p_image)
  ON CONFLICT (profile, task) DO UPDATE SET
    image = EXCLUDED.image,
    capture_date_time = (NOW() AT TIME ZONE 'America/Toronto'),
    words_correct = CASE WHEN image_uploads.task LIKE 'readAloud_%' THEN NULL ELSE image_uploads.words_correct END,
    words_total = CASE WHEN image_uploads.task LIKE 'readAloud_%' THEN NULL ELSE image_uploads.words_total END,
    missed_words = CASE WHEN image_uploads.task LIKE 'readAloud_%' THEN NULL ELSE image_uploads.missed_words END;
END;
$$;
GRANT EXECUTE ON FUNCTION af_upsert_image_upload(text, text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_grant_chore_reward.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd reports, this repo):
--   reports/daily_progress_report.html  -  parent Yes / edit amount then Yes.

-- BaerenEd: Credit kid_bank_balance for one chore photo (image_uploads.task key).
-- Idempotent: a second grant for the same profile+task_key does not add cash again.
-- POST /rest/v1/rpc/af_grant_chore_reward
--   {"p_profile":"AM","p_task_key":"chore_unload_dishwasher_2026-08-19","p_amount":2.00}

CREATE OR REPLACE FUNCTION af_grant_chore_reward(
  p_profile text,
  p_task_key text,
  p_amount numeric
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  img image_uploads%ROWTYPE;
  add_amount numeric;
  new_balance numeric;
BEGIN
  IF NULLIF(TRIM(COALESCE(p_profile, '')), '') IS NULL THEN
    RAISE EXCEPTION 'af_grant_chore_reward: p_profile is required';
  END IF;
  IF NULLIF(TRIM(COALESCE(p_task_key, '')), '') IS NULL THEN
    RAISE EXCEPTION 'af_grant_chore_reward: p_task_key is required';
  END IF;
  IF p_amount IS NULL OR p_amount < 0 THEN
    RAISE EXCEPTION 'af_grant_chore_reward: p_amount must be >= 0';
  END IF;

  add_amount := ROUND(p_amount, 2);

  SELECT * INTO img
  FROM image_uploads
  WHERE profile = p_profile AND task = p_task_key
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'af_grant_chore_reward: no image for profile % task %', p_profile, p_task_key;
  END IF;

  IF COALESCE(img.reward_granted, false) THEN
    SELECT COALESCE(kid_bank_balance, 0) INTO new_balance FROM user_data WHERE profile = p_profile;
    RETURN jsonb_build_object(
      'granted', false,
      'already_granted', true,
      'granted_amount', img.granted_amount,
      'kid_bank_balance', COALESCE(new_balance, 0)
    );
  END IF;

  UPDATE user_data
  SET
    kid_bank_balance = ROUND(COALESCE(kid_bank_balance, 0) + add_amount, 2),
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile
  RETURNING COALESCE(kid_bank_balance, 0) INTO new_balance;

  IF new_balance IS NULL THEN
    RAISE EXCEPTION 'af_grant_chore_reward: unknown profile %', p_profile;
  END IF;

  UPDATE image_uploads
  SET
    reward_granted = true,
    granted_amount = add_amount
  WHERE profile = p_profile AND task = p_task_key;

  RETURN jsonb_build_object(
    'granted', true,
    'already_granted', false,
    'granted_amount', add_amount,
    'kid_bank_balance', new_balance
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_grant_chore_reward(text, text, numeric) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_resend_chore_photo.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd reports, this repo):
--   reports/daily_progress_report.html  -  parent "Resend" after reviewing a chore photo.

-- BaerenEd: Parent rejects a chore photo/video — delete the image_uploads row and
-- mark the matching required task incomplete (reverse berries/mins if awarded).
-- If evidence is a chore-videos object, return storage_path so the client can
-- Storage-API-delete it (direct DELETE FROM storage.objects is blocked).
-- POST /rest/v1/rpc/af_resend_chore_photo
--   {"p_profile":"TE","p_image_task":"chore_make_bed_r1_2026-08-22"}

CREATE OR REPLACE FUNCTION af_resend_chore_photo(
  p_profile text,
  p_image_task text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  chore_id text;
  cur jsonb;
  task_title text;
  existing jsonb;
  old_status text;
  task_stars int;
  remove_berries int := 0;
  remove_mins int := 0;
  deleted_n int := 0;
  img_payload text;
  storage_path text;
BEGIN
  IF NULLIF(TRIM(COALESCE(p_profile, '')), '') IS NULL THEN
    RAISE EXCEPTION 'af_resend_chore_photo: p_profile is required';
  END IF;
  IF NULLIF(TRIM(COALESCE(p_image_task, '')), '') IS NULL THEN
    RAISE EXCEPTION 'af_resend_chore_photo: p_image_task is required';
  END IF;

  -- chore_{id}_r{reward}_{yyyy-MM-dd} or chore_{id}_{yyyy-MM-dd}
  chore_id := substring(p_image_task from '^chore_(.+)_r[0-9]+(?:\.[0-9]+)?_[0-9]{4}-[0-9]{2}-[0-9]{2}$');
  IF chore_id IS NULL THEN
    chore_id := substring(p_image_task from '^chore_(.+)_[0-9]{4}-[0-9]{2}-[0-9]{2}$');
  END IF;
  IF chore_id IS NULL THEN
    RAISE EXCEPTION 'af_resend_chore_photo: unrecognized image task key %', p_image_task;
  END IF;

  SELECT image INTO img_payload
  FROM image_uploads
  WHERE profile = p_profile AND task = p_image_task;

  IF img_payload LIKE 'storage:chore-videos/%' THEN
    storage_path := substring(img_payload from length('storage:chore-videos/') + 1);
  END IF;

  DELETE FROM image_uploads
  WHERE profile = p_profile AND task = p_image_task;
  GET DIAGNOSTICS deleted_n = ROW_COUNT;

  SELECT COALESCE(required_tasks, '{}'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'af_resend_chore_photo: unknown profile %', p_profile;
  END IF;

  SELECT e.key INTO task_title
  FROM jsonb_each(cur) AS e(key, value)
  WHERE (e.value->>'url') ILIKE '%choreId=' || chore_id || '%'
     OR (e.value->>'url') ILIKE '%choreId%3D' || chore_id || '%'
  LIMIT 1;

  IF task_title IS NOT NULL THEN
    existing := cur->task_title;
    old_status := existing->>'status';
    IF lower(COALESCE(old_status, '')) = 'complete' THEN
      task_stars := COALESCE((existing->>'stars')::int, 0);
      IF task_stars > 0 THEN
        remove_berries := task_stars;
        remove_mins := af_get_stars_to_minutes(task_stars);
      END IF;
    END IF;

    UPDATE user_data
    SET
      required_tasks = jsonb_set(
        cur,
        ARRAY[task_title],
        (COALESCE(existing, '{}'::jsonb) || jsonb_build_object(
          'status', 'incomplete',
          'correct', 0,
          'incorrect', 0,
          'questions', 0
        )),
        true
      ),
      berries_earned = GREATEST(0, COALESCE(berries_earned, 0) - remove_berries),
      banked_mins = GREATEST(0, COALESCE(banked_mins, 0) - remove_mins),
      last_updated = (NOW() AT TIME ZONE 'America/Toronto')
    WHERE profile = p_profile;
  END IF;

  RETURN jsonb_build_object(
    'deleted_images', deleted_n,
    'chore_id', chore_id,
    'required_task_title', task_title,
    'berries_removed', remove_berries,
    'mins_removed', remove_mins,
    'storage_path', storage_path
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_resend_chore_photo(text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_delete_image_uploads_ilike.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfDeleteImageUploadsIlike.
--   app/src/main/java/com/talq2me/baerened/SpellingOCRActivity.kt  -  clear old spelling OCR images on launch.

-- BaerenEd: af_delete_image_uploads_ilike

CREATE OR REPLACE FUNCTION af_delete_image_uploads_ilike(p_profile text, p_task_pattern text)
RETURNS int
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  n int;
BEGIN
  DELETE FROM image_uploads
  WHERE profile = p_profile AND task ILIKE p_task_pattern;
  GET DIAGNOSTICS n = ROW_COUNT;
  RETURN n;
END;
$$;
GRANT EXECUTE ON FUNCTION af_delete_image_uploads_ilike(text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_image_upload_id.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt - invokeAfGetImageUploadId.
--   app/src/main/java/com/talq2me/baerened/SpellingOCRActivity.kt - replace prior upload for same task pattern.

-- BaerenEd: af_get_image_upload_id

CREATE OR REPLACE FUNCTION af_get_image_upload_id(p_profile text, p_task_pattern text)
RETURNS bigint
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT i.id
  FROM image_uploads i
  WHERE i.profile = p_profile AND i.task LIKE p_task_pattern
  ORDER BY i.id
  LIMIT 1;
$$;
GRANT EXECUTE ON FUNCTION af_get_image_upload_id(text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_delete_image_upload_by_id.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfDeleteImageUploadById.
--   app/src/main/java/com/talq2me/baerened/SpellingOCRActivity.kt  -  delete existing row before upsert.

-- BaerenEd: af_delete_image_upload_by_id
-- (from af_data_access_rpcs.sql)

CREATE OR REPLACE FUNCTION af_delete_image_upload_by_id(p_id bigint)
RETURNS void
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
AS $$
  DELETE FROM image_uploads WHERE id = p_id;
$$;
GRANT EXECUTE ON FUNCTION af_delete_image_upload_by_id(bigint) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_required.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpdateRequiredTask.
--   app/src/main/java/com/talq2me/baerened/DailyProgressManager.kt  -  pushSingleItemUpdateToCloud (SingleItemUpdate.RequiredTask).

-- BaerenEd: Update a single required task by title. Only non-null parameters are applied; others preserve existing values.
-- When status is set to 'complete', adds the task's stars (from DB) to berries_earned and stars-to-minutes to banked_mins.
-- Requires af_get_stars_to_minutes (af_get_stars_to_minutes.sql). Identifies task by p_task_title (key in required_tasks JSONB).
-- Call: POST /rest/v1/rpc/af_update_tasks_required with body e.g.
--   {"p_profile": "TE", "p_task_title": "Math", "p_status": "complete", "p_correct": 5, "p_incorrect": 1, "p_questions": 6}

CREATE OR REPLACE FUNCTION af_update_tasks_required(
  p_profile text,
  p_task_title text,
  p_status text DEFAULT NULL,
  p_correct int DEFAULT NULL,
  p_incorrect int DEFAULT NULL,
  p_questions int DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  cur jsonb;
  existing jsonb;
  new_task jsonb;
  old_status text;
  new_status text;
  task_stars int;
  add_berries int := 0;
  add_mins int := 0;
  v_launch text;
  v_url text;
BEGIN
  SELECT COALESCE(required_tasks, '{}'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;

  existing := cur->p_task_title;
  old_status := existing->>'status';
  new_status := COALESCE(p_status, old_status, 'incomplete');

  new_task := COALESCE(existing, '{}'::jsonb)
    || jsonb_build_object(
      'status', new_status,
      'correct', CASE WHEN p_correct IS NOT NULL THEN to_jsonb(p_correct) ELSE existing->'correct' END,
      'incorrect', CASE WHEN p_incorrect IS NOT NULL THEN to_jsonb(p_incorrect) ELSE existing->'incorrect' END,
      'questions', CASE WHEN p_questions IS NOT NULL THEN to_jsonb(p_questions) ELSE existing->'questions' END
    );
  new_task := new_task || (COALESCE(existing, '{}'::jsonb) - 'status' - 'correct' - 'incorrect' - 'questions');

  -- When transitioning to complete, add task's stars to berries_earned and to banked_mins (via af_get_stars_to_minutes)
  IF new_status = 'complete' AND (old_status IS NULL OR old_status != 'complete') THEN
    task_stars := COALESCE((new_task->>'stars')::int, 0);
    IF task_stars > 0 THEN
      add_berries := task_stars;
      add_mins := af_get_stars_to_minutes(task_stars);
    END IF;
  END IF;

  UPDATE user_data
  SET
    required_tasks = jsonb_set(cur, ARRAY[p_task_title], new_task, true),
    berries_earned = COALESCE(berries_earned, 0) + add_berries,
    banked_mins = COALESCE(banked_mins, 0) + add_mins,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;

  -- Lesson-gated launches: count each incomplete→complete toward 2 passes, then
  -- stay complete across daily resets until FamilyChecker/Grok changes content.
  IF new_status = 'complete'
     AND (old_status IS NULL OR old_status IS DISTINCT FROM 'complete') THEN
    v_launch := COALESCE(new_task->>'launch', existing->>'launch');
    v_url := COALESCE(new_task->>'url', existing->>'url');
    IF v_launch IN ('readAloud', 'ufliWordChains', 'ufliIrregularWords')
       OR v_launch LIKE 'choreUfliSentence%' THEN
      PERFORM af_mark_lesson_passed(p_profile, v_launch, v_url);
    END IF;
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_required(text, text, text, int, int, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_practice.sql
-- -----------------------------------------------------------------------------
-- Deploy to Supabase from this repo only; the Android app invokes PostgREST RPCs on Supabase.
-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeAfUpdatePracticeTask; DailyProgressManager (SingleItemUpdate.PracticeTask).
--   af_update_task_completion (optional section) delegates here.
--
-- On each practice task completion: increment times_completed, aggregate correct/incorrect/questions_answered,
-- set this task's "completed" to true, award berries/minutes when applicable.
--
-- Lifetime counters (times_completed, correct, incorrect, questions_answered) are never cleared here;
-- only daily reset clears user_data as a whole.
--
-- Repeatable Extra Practice map: when every task **visible today** (same filters as af_get_tasks_practice)
-- is complete (completed flag, else legacy times_completed > 0), set "completed" to false on all map
-- entries so the set can be run again. Hidden / wrong-day rows must not block reset. Counters unchanged.
--
-- Call: POST /rest/v1/rpc/af_update_tasks_practice with body e.g.
--   {"p_profile": "TE", "p_task_title": "Time Telling", "p_times_completed": 2, "p_stars": 3, "p_correct": 10, "p_incorrect": 0, "p_questions_answered": 10}

CREATE OR REPLACE FUNCTION af_update_tasks_practice(
  p_profile text,
  p_task_title text,
  p_times_completed int DEFAULT NULL,
  p_stars int DEFAULT NULL,
  p_correct int DEFAULT NULL,
  p_incorrect int DEFAULT NULL,
  p_questions_answered int DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  cur jsonb;
  existing jsonb;
  new_task jsonb;
  old_tc int;
  new_tc int;
  delta int;
  add_berries int := 0;
  add_mins int := 0;
  updated_practice jsonb;
  reset_practice jsonb;
BEGIN
  SELECT COALESCE(practice_tasks, '{}'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;
  existing := cur->p_task_title;
  old_tc := COALESCE((existing->>'times_completed')::int, 0);
  -- DB-owned increment: when app omits p_times_completed, treat completion RPC as +1.
  new_tc := CASE WHEN p_times_completed IS NOT NULL THEN p_times_completed ELSE old_tc + 1 END;

  new_task := COALESCE(existing, '{}'::jsonb)
    || jsonb_build_object(
      'times_completed', to_jsonb(new_tc),
      'completed', to_jsonb(true),
      -- DB-owned accumulation for completion event metrics.
      'correct', CASE WHEN p_correct IS NOT NULL THEN to_jsonb(COALESCE((existing->>'correct')::int, 0) + p_correct) ELSE existing->'correct' END,
      'incorrect', CASE WHEN p_incorrect IS NOT NULL THEN to_jsonb(COALESCE((existing->>'incorrect')::int, 0) + p_incorrect) ELSE existing->'incorrect' END,
      'questions_answered', CASE WHEN p_questions_answered IS NOT NULL THEN to_jsonb(COALESCE((existing->>'questions_answered')::int, 0) + p_questions_answered) ELSE existing->'questions_answered' END
    );
  new_task := new_task
    || (COALESCE(existing, '{}'::jsonb) - 'times_completed' - 'correct' - 'incorrect' - 'questions_answered' - 'completed');

  updated_practice := jsonb_set(cur, ARRAY[p_task_title], new_task, true);

  IF p_stars IS NOT NULL AND p_stars > 0 AND new_tc > old_tc THEN
    delta := new_tc - old_tc;
    add_berries := delta * p_stars;
    add_mins := delta * af_get_stars_to_minutes(p_stars);
  END IF;

  -- All *visible today* tasks complete (matches af_get_tasks_practice) → clear completed only (next pass).
  IF EXISTS (SELECT 1 FROM jsonb_each(updated_practice))
     AND (
       WITH p AS (
         SELECT
           updated_practice AS v_tasks,
           (now() AT TIME ZONE 'America/Toronto')::date AS v_today_date,
           lower(to_char((now() AT TIME ZONE 'America/Toronto'), 'Dy')) AS v_today_short
       ),
       vis AS (
         SELECT
           e.key,
           e.value,
           CASE
             WHEN (e.value ? 'completed') THEN COALESCE((e.value->>'completed')::boolean, false)
             ELSE COALESCE((e.value->>'times_completed')::int, 0) > 0
           END AS is_done
         FROM p
         CROSS JOIN jsonb_each(p.v_tasks) AS e(key, value)
         WHERE
           NOT (
             NULLIF(TRIM(COALESCE(e.value->>'disable', '')), '') IS NOT NULL
             AND to_date(e.value->>'disable', 'Mon DD, YYYY') IS NOT NULL
             AND p.v_today_date < to_date(e.value->>'disable', 'Mon DD, YYYY')
           )
           AND NOT EXISTS (
             SELECT 1
             FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'hidedays', ''), ' ', '')), ',')) AS d(day_token)
             WHERE d.day_token = p.v_today_short
           )
           AND (
             NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NULL
             OR EXISTS (
               SELECT 1
               FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'displayDays', ''), ' ', '')), ',')) AS d(day_token)
               WHERE d.day_token = p.v_today_short
             )
           )
           AND (
             NULLIF(TRIM(COALESCE(e.value->>'displayDays', '')), '') IS NOT NULL
             OR NULLIF(TRIM(COALESCE(e.value->>'showdays', '')), '') IS NULL
             OR EXISTS (
               SELECT 1
               FROM unnest(string_to_array(lower(replace(COALESCE(e.value->>'showdays', ''), ' ', '')), ',')) AS d(day_token)
               WHERE d.day_token = p.v_today_short
             )
           )
       )
       SELECT (SELECT COUNT(*)::int FROM vis) > 0
              AND NOT EXISTS (SELECT 1 FROM vis WHERE NOT vis.is_done)
     )
  THEN
    SELECT jsonb_object_agg(
      e.key,
      e.value || jsonb_build_object('completed', false)
    )
    INTO reset_practice
    FROM jsonb_each(updated_practice) AS e;
    IF reset_practice IS NOT NULL THEN
      updated_practice := reset_practice;
    END IF;
  END IF;

  UPDATE user_data
  SET
    practice_tasks = updated_practice,
    berries_earned = COALESCE(berries_earned, 0) + add_berries,
    banked_mins = COALESCE(banked_mins, 0) + add_mins,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_practice(text, text, int, int, int, int, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_bonus.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeAfUpdateBonusTask; DailyProgressManager (SingleItemUpdate.BonusTask).

-- BaerenEd: Update a single bonus task by title. Same semantics as af_update_tasks_practice but for bonus_tasks column.
-- Call: POST /rest/v1/rpc/af_update_tasks_bonus with body e.g.
--   {"p_profile": "TE", "p_task_title": "Bonus Game", "p_times_completed": 1, "p_stars": 2, "p_correct": 5, "p_incorrect": 0, "p_questions_answered": 5}

CREATE OR REPLACE FUNCTION af_update_tasks_bonus(
  p_profile text,
  p_task_title text,
  p_times_completed int DEFAULT NULL,
  p_stars int DEFAULT NULL,
  p_correct int DEFAULT NULL,
  p_incorrect int DEFAULT NULL,
  p_questions_answered int DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  cur jsonb;
  existing jsonb;
  new_task jsonb;
  old_tc int;
  new_tc int;
  delta int;
  add_berries int := 0;
  add_mins int := 0;
BEGIN
  SELECT COALESCE(bonus_tasks, '{}'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;
  existing := cur->p_task_title;
  old_tc := COALESCE((existing->>'times_completed')::int, 0);
  -- DB-owned increment: when app omits p_times_completed, treat completion RPC as +1.
  new_tc := CASE WHEN p_times_completed IS NOT NULL THEN p_times_completed ELSE old_tc + 1 END;

  new_task := COALESCE(existing, '{}'::jsonb)
    || jsonb_build_object(
      'times_completed', to_jsonb(new_tc),
      -- DB-owned accumulation for completion event metrics.
      'correct', CASE WHEN p_correct IS NOT NULL THEN to_jsonb(COALESCE((existing->>'correct')::int, 0) + p_correct) ELSE existing->'correct' END,
      'incorrect', CASE WHEN p_incorrect IS NOT NULL THEN to_jsonb(COALESCE((existing->>'incorrect')::int, 0) + p_incorrect) ELSE existing->'incorrect' END,
      'questions_answered', CASE WHEN p_questions_answered IS NOT NULL THEN to_jsonb(COALESCE((existing->>'questions_answered')::int, 0) + p_questions_answered) ELSE existing->'questions_answered' END
    );
  new_task := new_task || (COALESCE(existing, '{}'::jsonb) - 'times_completed' - 'correct' - 'incorrect' - 'questions_answered');

  IF p_stars IS NOT NULL AND p_stars > 0 AND new_tc > old_tc THEN
    delta := new_tc - old_tc;
    add_berries := delta * p_stars;
    add_mins := delta * af_get_stars_to_minutes(p_stars);
  END IF;

  UPDATE user_data
  SET
    bonus_tasks = jsonb_set(cur, ARRAY[p_task_title], new_task, true),
    berries_earned = COALESCE(berries_earned, 0) + add_berries,
    banked_mins = COALESCE(banked_mins, 0) + add_mins,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_bonus(text, text, int, int, int, int, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_required_progress_today.sql
-- -----------------------------------------------------------------------------
-- Deploy to Supabase from this repo only; the Android app invokes PostgREST RPCs on Supabase.
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetRequiredProgressToday.
--   app/src/main/java/com/talq2me/baerened/BattleHubActivity.kt  -  Earn Extra Berries / Daily Spin gate; battle-end snapshot.
--
-- BaerenEd: combined "today's required progress" needed by Battle Hub.
--   all_done       : true iff every visible-today required task AND every visible-today checklist item with stars>0 is complete/done.
--                    Special case (matches legacy DailyProgressManager): if nothing is visible today, returns true only when both
--                    required_tasks and checklist_items are literally empty in user_data (kid has nothing to do at all).
--   earned_berries : sum of berry_value for the visible rows that are currently complete/done. Used to snapshot/compare across battles.

DROP FUNCTION IF EXISTS af_get_required_progress_today(text);

CREATE OR REPLACE FUNCTION af_get_required_progress_today(p_profile text)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH
    raw AS (
      SELECT
        COALESCE(required_tasks, '{}'::jsonb)   AS rt,
        COALESCE(checklist_items, '{}'::jsonb)  AS ci
      FROM user_data
      WHERE profile = p_profile
    ),
    -- af_get_tasks_required already applies today's day-rules (showdays/hidedays/displayDays/disable).
    -- We additionally drop checklist rows with stars<=0 to match the legacy "stars > 0" filter.
    rows AS (
      SELECT
        lower(t.completion_status) AS s,
        COALESCE(t.berry_value, 0) AS b
      FROM af_get_tasks_required(p_profile) AS t
      WHERE NOT t.is_checklist OR COALESCE(t.berry_value, 0) > 0
    )
  SELECT jsonb_build_object(
    'all_done',
    CASE
      WHEN EXISTS (SELECT 1 FROM rows) THEN
        NOT EXISTS (SELECT 1 FROM rows WHERE s NOT IN ('complete', 'done'))
      ELSE
        COALESCE((SELECT (rt = '{}'::jsonb AND ci = '{}'::jsonb) FROM raw), false)
    END,
    'earned_berries',
    COALESCE((SELECT SUM(b) FROM rows WHERE s IN ('complete', 'done')), 0)::int
  );
$$;

GRANT EXECUTE ON FUNCTION af_get_required_progress_today(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_edu_site_resolve_goal_params.sql
-- -----------------------------------------------------------------------------
-- Resolve verify_params (+ site defaults) into metric / target / value_mode / compare.
-- compare: gte (need at least target, e.g. Anton exercises >= 3) | lte (need at most target, e.g. Anton incomplete=0)
-- Used by af_eval_edu_site_goal.

CREATE OR REPLACE FUNCTION af_edu_site_resolve_goal_params(
  p_site_kind text,
  p_verify_params jsonb
)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_kind text := lower(btrim(COALESCE(p_site_kind, '')));
  v_params jsonb := COALESCE(p_verify_params, '{}'::jsonb);
  v_metric text;
  v_target numeric;
  v_mode text;
  v_compare text;
BEGIN
  v_metric := NULLIF(btrim(COALESCE(v_params->>'metric', '')), '');
  v_mode := lower(NULLIF(btrim(COALESCE(v_params->>'value_mode', '')), ''));
  v_compare := lower(NULLIF(btrim(COALESCE(v_params->>'compare', '')), ''));

  IF v_params ? 'target' AND (v_params->>'target') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
    v_target := (v_params->>'target')::numeric;
  END IF;

  -- Aliases
  IF v_target IS NULL AND v_params ? 'min_books' AND (v_params->>'min_books') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
    v_metric := COALESCE(v_metric, 'books');
    v_target := (v_params->>'min_books')::numeric;
  END IF;
  IF v_target IS NULL AND v_params ? 'min_sessions' AND (v_params->>'min_sessions') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
    v_metric := COALESCE(v_metric, 'sessions');
    v_target := (v_params->>'min_sessions')::numeric;
  END IF;
  IF v_target IS NULL AND v_params ? 'min_feathers' AND (v_params->>'min_feathers') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
    v_metric := COALESCE(v_metric, 'feathers');
    v_target := (v_params->>'min_feathers')::numeric;
  END IF;
  IF v_target IS NULL AND v_params ? 'min_minutes' AND (v_params->>'min_minutes') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
    v_metric := COALESCE(v_metric, 'minutes');
    v_target := (v_params->>'min_minutes')::numeric;
  END IF;
  IF v_target IS NULL AND v_params ? 'max_incomplete' AND (v_params->>'max_incomplete') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
    v_metric := COALESCE(v_metric, 'incomplete');
    v_target := (v_params->>'max_incomplete')::numeric;
    v_compare := COALESCE(v_compare, 'lte');
    v_mode := COALESCE(v_mode, 'daily');
  END IF;
  IF v_target IS NULL AND v_params ? 'min_exercises' AND (v_params->>'min_exercises') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
    v_metric := COALESCE(v_metric, 'exercises');
    v_target := (v_params->>'min_exercises')::numeric;
    v_compare := COALESCE(v_compare, 'gte');
    v_mode := COALESCE(v_mode, 'daily');
  END IF;

  -- Site defaults
  IF v_kind = 'motoufo' THEN
    v_metric := COALESCE(v_metric, 'feathers');
    v_mode := COALESCE(v_mode, 'cumulative');
    v_compare := COALESCE(v_compare, 'gte');
  ELSIF v_kind = 'rallye_lecture' THEN
    v_metric := COALESCE(v_metric, 'books');
    v_mode := COALESCE(v_mode, 'cumulative');
    v_compare := COALESCE(v_compare, 'gte');
  ELSIF v_kind = 'xtramath' THEN
    v_metric := COALESCE(v_metric, 'sessions');
    v_mode := COALESCE(v_mode, 'daily');
    v_compare := COALESCE(v_compare, 'gte');
  ELSIF v_kind = 'anton' THEN
    v_metric := COALESCE(v_metric, 'incomplete');
    v_mode := COALESCE(v_mode, 'daily');
    v_compare := COALESCE(v_compare, 'lte');
    IF v_target IS NULL THEN
      v_target := 0;
    END IF;
  ELSIF v_kind = 'northstar_math' THEN
    v_mode := COALESCE(v_mode, 'cumulative');
    v_compare := COALESCE(v_compare, 'gte');
  ELSE
    v_mode := COALESCE(v_mode, 'cumulative');
    v_compare := COALESCE(v_compare, 'gte');
  END IF;

  IF v_metric IS NULL OR v_metric = '' THEN
    v_metric := 'value';
  END IF;
  IF v_mode NOT IN ('cumulative', 'daily') THEN
    v_mode := 'cumulative';
  END IF;
  IF v_compare NOT IN ('gte', 'lte') THEN
    v_compare := 'gte';
  END IF;

  RETURN jsonb_build_object(
    'metric', v_metric,
    'target', v_target,
    'value_mode', v_mode,
    'compare', v_compare
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_edu_site_resolve_goal_params(text, jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_edu_site_extract_metrics.sql
-- -----------------------------------------------------------------------------
-- Site-specific extraction: raw scrape JSON (+ optional flat metrics) -> metrics jsonb + value_mode.
-- Does not compute *_today (caller diffs against prior snapshot).

CREATE OR REPLACE FUNCTION af_edu_site_extract_metrics(
  p_site_kind text,
  p_raw jsonb,
  p_metrics jsonb DEFAULT NULL,
  p_value_mode text DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_kind text := lower(btrim(COALESCE(p_site_kind, '')));
  v_raw jsonb := COALESCE(p_raw, '{}'::jsonb);
  v_in jsonb := COALESCE(p_metrics, '{}'::jsonb);
  v_metrics jsonb := '{}'::jsonb;
  v_mode text := lower(NULLIF(btrim(COALESCE(p_value_mode, '')), ''));
BEGIN
  IF v_kind = 'rallye_lecture' THEN
    v_metrics := jsonb_strip_nulls(jsonb_build_object(
      'books', CASE
        WHEN (v_raw->>'livres_lus') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'livres_lus')::numeric
        WHEN (v_in->>'books') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'books')::numeric
        ELSE NULL
      END,
      'reussite_du_moment_pct', CASE
        WHEN (v_raw->>'reussite_du_moment_pct') ~ '^-?[0-9]+(\.[0-9]+)?$'
          THEN (v_raw->>'reussite_du_moment_pct')::numeric
        ELSE NULL
      END,
      'badges_obtenus', CASE
        WHEN (v_raw->>'badges_obtenus') ~ '^-?[0-9]+(\.[0-9]+)?$'
          THEN (v_raw->>'badges_obtenus')::numeric
        ELSE NULL
      END,
      'derniers_livres_count', CASE
        WHEN (v_raw->>'derniers_livres_count') ~ '^-?[0-9]+(\.[0-9]+)?$'
          THEN (v_raw->>'derniers_livres_count')::numeric
        ELSE NULL
      END,
      'derniers_livres_avg_pct', CASE
        WHEN (v_raw->>'derniers_livres_avg_pct') ~ '^-?[0-9]+(\.[0-9]+)?$'
          THEN (v_raw->>'derniers_livres_avg_pct')::numeric
        ELSE NULL
      END
    ));
    v_mode := COALESCE(v_mode, 'cumulative');
  ELSIF v_kind = 'motoufo' THEN
    v_metrics := jsonb_strip_nulls(jsonb_build_object(
      'feathers', CASE
        WHEN (v_raw->>'feathers') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'feathers')::numeric
        WHEN (v_in->>'feathers') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'feathers')::numeric
        WHEN (v_raw->>'total_feathers') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'total_feathers')::numeric
        WHEN (v_in->>'total_feathers') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'total_feathers')::numeric
        ELSE NULL
      END
    ));
    IF v_metrics = '{}'::jsonb AND v_in <> '{}'::jsonb THEN
      v_metrics := v_in;
    END IF;
    v_mode := COALESCE(v_mode, 'cumulative');
  ELSIF v_kind = 'anton' THEN
    -- incomplete: exercises still left (often goal incomplete <= 0).
    -- exercises: exercises finished today (goal exercises >= target, e.g. 3).
    v_metrics := jsonb_strip_nulls(jsonb_build_object(
      'incomplete', CASE
        WHEN (v_raw->>'incomplete') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'incomplete')::numeric
        WHEN (v_in->>'incomplete') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'incomplete')::numeric
        WHEN (v_raw->>'incomplete_exercises') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'incomplete_exercises')::numeric
        WHEN (v_in->>'incomplete_exercises') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'incomplete_exercises')::numeric
        ELSE NULL
      END,
      'exercises', CASE
        WHEN (v_raw->>'exercises') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'exercises')::numeric
        WHEN (v_in->>'exercises') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'exercises')::numeric
        WHEN (v_raw->>'completed_exercises') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'completed_exercises')::numeric
        WHEN (v_in->>'completed_exercises') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'completed_exercises')::numeric
        WHEN (v_raw->>'exercises_done') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'exercises_done')::numeric
        WHEN (v_in->>'exercises_done') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'exercises_done')::numeric
        WHEN (v_raw->>'exercises_completed') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_raw->>'exercises_completed')::numeric
        WHEN (v_in->>'exercises_completed') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_in->>'exercises_completed')::numeric
        ELSE NULL
      END
    ));
    -- Keep a finished-count even when incomplete is also present; extracted keys win.
    IF v_metrics = '{}'::jsonb AND v_in <> '{}'::jsonb THEN
      v_metrics := v_in;
    ELSIF v_in <> '{}'::jsonb THEN
      v_metrics := v_in || v_metrics;
    END IF;
    v_mode := COALESCE(v_mode, 'daily');
  ELSE
    -- Generic: prefer caller metrics; merge numeric scalars from raw.
    v_metrics := v_in;
    IF v_metrics = '{}'::jsonb THEN
      v_metrics := v_raw - 'student' - 'scraped_at' - 'source_url' - 'derniers_livres';
    END IF;
    v_mode := COALESCE(v_mode, 'cumulative');
  END IF;

  IF v_mode NOT IN ('cumulative', 'daily') THEN
    v_mode := 'cumulative';
  END IF;

  RETURN jsonb_build_object(
    'metrics', COALESCE(v_metrics, '{}'::jsonb),
    'value_mode', v_mode
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_edu_site_extract_metrics(text, jsonb, jsonb, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_edu_site_goal_met_today.sql
-- -----------------------------------------------------------------------------
-- True if today's edu_site_daily_goals row for this task is goal_met or parent_override.

CREATE OR REPLACE FUNCTION af_edu_site_goal_met_today(
  p_profile text,
  p_task_title text
)
RETURNS boolean
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_title text := btrim(COALESCE(p_task_title, ''));
  v_date date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  v_ok boolean := false;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') OR v_title = '' THEN
    RETURN false;
  END IF;

  SELECT COALESCE(g.goal_met, false) OR COALESCE(g.parent_override, false)
    INTO v_ok
  FROM edu_site_daily_goals g
  WHERE g.profile = v_profile
    AND g.goal_date = v_date
    AND g.task_title = v_title;

  RETURN COALESCE(v_ok, false);
END;
$$;

GRANT EXECUTE ON FUNCTION af_edu_site_goal_met_today(text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_maybe_complete_edu_site_checker_run.sql
-- -----------------------------------------------------------------------------
-- Mark edu_site_checker_runs complete when every visible-today verify_kind task has goal_met
-- (or parent_override). No outbound webhook in this path.

CREATE OR REPLACE FUNCTION af_maybe_complete_edu_site_checker_run(p_profile text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_date date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  v_pending int := 0;
  v_total int := 0;
  v_status text;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RETURN jsonb_build_object('ok', false, 'reason', 'invalid_profile');
  END IF;

  SELECT
    count(*)::int,
    count(*) FILTER (
      WHERE NOT COALESCE(g.goal_met, false) AND NOT COALESCE(g.parent_override, false)
    )::int
  INTO v_total, v_pending
  FROM af_get_tasks_required(v_profile) AS t
  INNER JOIN web_assignments wa
    ON wa.profile = v_profile
   AND wa.title = t.task_name
   AND wa.section = CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END
   AND wa.enabled
   AND btrim(COALESCE(wa.verify_kind, '')) <> ''
  LEFT JOIN edu_site_daily_goals g
    ON g.profile = v_profile
   AND g.goal_date = v_date
   AND g.task_title = t.task_name;

  INSERT INTO edu_site_checker_runs (profile, check_date, status, webhook_sent, webhook_send_count)
  VALUES (v_profile, v_date, 'incomplete', false, 0)
  ON CONFLICT (profile, check_date) DO NOTHING;

  IF v_total > 0 AND v_pending = 0 THEN
    v_status := 'complete';
  ELSE
    v_status := 'incomplete';
  END IF;

  UPDATE edu_site_checker_runs
  SET status = v_status
  WHERE profile = v_profile
    AND check_date = v_date;

  RETURN jsonb_build_object(
    'profile', v_profile,
    'date', to_char(v_date, 'YYYY-MM-DD'),
    'status', v_status,
    'verify_tasks', v_total,
    'pending', v_pending
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_maybe_complete_edu_site_checker_run(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_eval_edu_site_goal.sql
-- -----------------------------------------------------------------------------
-- Evaluate daily goals for visible-today assignments matching p_site_kind.
-- Uses latest snapshot for today vs prior-day baseline when value_mode = cumulative.

CREATE OR REPLACE FUNCTION af_eval_edu_site_goal(
  p_profile text,
  p_site_kind text,
  p_date date DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_kind text := lower(btrim(COALESCE(p_site_kind, '')));
  v_date date := COALESCE(p_date, (NOW() AT TIME ZONE 'America/Toronto')::date);
  v_now timestamp(3) := (NOW() AT TIME ZONE 'America/Toronto');
  r record;
  v_resolved jsonb;
  v_metric text;
  v_target numeric;
  v_mode text;
  v_compare text;
  v_snap jsonb;
  v_baseline jsonb;
  v_current numeric;
  v_base numeric;
  v_measured numeric;
  v_met boolean;
  v_note text;
  v_today_key text;
  req jsonb;
  chk jsonb;
  patch jsonb;
  v_results jsonb := '[]'::jsonb;
  v_section text;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_kind = '' THEN
    RAISE EXCEPTION 'p_site_kind is required';
  END IF;

  SELECT COALESCE(required_tasks, '{}'::jsonb), COALESCE(checklist_items, '{}'::jsonb)
    INTO req, chk
  FROM user_data
  WHERE profile = v_profile
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Unknown profile: %', p_profile;
  END IF;

  -- Latest snapshot for this site on/before goal date (prefer same day).
  SELECT s.metrics INTO v_snap
  FROM edu_site_progress_snapshots s
  WHERE s.profile = v_profile
    AND lower(s.site_kind) = v_kind
    AND s.snapshot_date <= v_date
  ORDER BY s.snapshot_date DESC, s.id DESC
  LIMIT 1;

  SELECT s.metrics INTO v_baseline
  FROM edu_site_progress_snapshots s
  WHERE s.profile = v_profile
    AND lower(s.site_kind) = v_kind
    AND s.snapshot_date < v_date
  ORDER BY s.snapshot_date DESC, s.id DESC
  LIMIT 1;

  FOR r IN
    SELECT
      t.task_name,
      t.is_checklist,
      wa.verify_params,
      wa.section
    FROM af_get_tasks_required(v_profile) AS t
    INNER JOIN web_assignments wa
      ON wa.profile = v_profile
     AND wa.title = t.task_name
     AND wa.section = CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END
     AND wa.enabled
     AND lower(btrim(COALESCE(wa.verify_kind, ''))) = v_kind
  LOOP
    v_resolved := af_edu_site_resolve_goal_params(v_kind, r.verify_params);
    v_metric := v_resolved->>'metric';
    v_mode := v_resolved->>'value_mode';
    v_compare := COALESCE(NULLIF(v_resolved->>'compare', ''), 'gte');
    v_target := CASE
      WHEN (v_resolved->>'target') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_resolved->>'target')::numeric
      ELSE NULL
    END;
    v_today_key := v_metric || '_today';
    v_section := CASE WHEN r.is_checklist THEN 'checklist' ELSE 'required' END;
    v_note := NULL;
    v_met := false;
    v_measured := NULL;
    v_base := NULL;
    v_current := NULL;

    IF v_snap IS NULL THEN
      v_note := 'no snapshot yet';
    ELSIF v_target IS NULL THEN
      v_note := 'no target in verify_params';
    ELSIF v_mode = 'daily' THEN
      IF (v_snap->>v_metric) ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
        v_measured := (v_snap->>v_metric)::numeric;
      ELSIF (v_snap->>v_today_key) ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
        v_measured := (v_snap->>v_today_key)::numeric;
      END IF;
      IF v_measured IS NULL THEN
        v_note := 'metric missing in snapshot: ' || v_metric;
      ELSE
        IF v_compare = 'lte' THEN
          v_met := v_measured <= v_target;
          IF NOT v_met THEN
            v_note := format('need %s <= %s, have %s', v_metric, v_target, v_measured);
          END IF;
        ELSE
          v_met := v_measured >= v_target;
          IF NOT v_met THEN
            v_note := format('need %s %s today, have %s', v_target, v_metric, v_measured);
          END IF;
        END IF;
      END IF;
    ELSE
      -- cumulative: prefer precomputed *_today on snapshot; else diff vs prior day
      IF (v_snap->>v_today_key) ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
        v_measured := (v_snap->>v_today_key)::numeric;
        IF v_baseline IS NOT NULL AND (v_baseline->>v_metric) ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
          v_base := (v_baseline->>v_metric)::numeric;
        END IF;
        IF (v_snap->>v_metric) ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
          v_current := (v_snap->>v_metric)::numeric;
        END IF;
      ELSIF (v_snap->>v_metric) ~ '^-?[0-9]+(\.[0-9]+)?$' THEN
        v_current := (v_snap->>v_metric)::numeric;
        IF v_baseline IS NULL OR NOT ((v_baseline->>v_metric) ~ '^-?[0-9]+(\.[0-9]+)?$') THEN
          v_note := 'need prior snapshot';
          v_measured := NULL;
        ELSE
          v_base := (v_baseline->>v_metric)::numeric;
          v_measured := v_current - v_base;
        END IF;
      ELSE
        v_note := 'metric missing in snapshot: ' || v_metric;
      END IF;

      IF v_measured IS NOT NULL AND v_target IS NOT NULL THEN
        IF v_compare = 'lte' THEN
          v_met := v_measured <= v_target;
          IF NOT v_met AND v_note IS NULL THEN
            v_note := format('need %s <= %s, have %s', v_metric, v_target, v_measured);
          END IF;
        ELSE
          v_met := v_measured >= v_target;
          IF NOT v_met AND v_note IS NULL THEN
            v_note := format('need %s %s today, have %s', v_target, v_metric, v_measured);
          END IF;
        END IF;
      END IF;
    END IF;

    -- Preserve parent_override if already set
    INSERT INTO edu_site_daily_goals AS g (
      profile, goal_date, site_kind, task_title, section,
      target, metric, value_mode, measured_value, baseline_value,
      goal_met, parent_override, note, evaluated_at
    ) VALUES (
      v_profile, v_date, v_kind, r.task_name, v_section,
      v_target, v_metric, v_mode, v_measured, v_base,
      v_met, false, v_note, v_now
    )
    ON CONFLICT (profile, goal_date, task_title) DO UPDATE SET
      site_kind = EXCLUDED.site_kind,
      section = EXCLUDED.section,
      target = EXCLUDED.target,
      metric = EXCLUDED.metric,
      value_mode = EXCLUDED.value_mode,
      measured_value = EXCLUDED.measured_value,
      baseline_value = EXCLUDED.baseline_value,
      goal_met = CASE WHEN g.parent_override THEN true ELSE EXCLUDED.goal_met END,
      note = CASE WHEN g.parent_override THEN COALESCE(g.note, EXCLUDED.note) ELSE EXCLUDED.note END,
      evaluated_at = EXCLUDED.evaluated_at;

    SELECT COALESCE(g.goal_met, false) OR COALESCE(g.parent_override, false), g.note
      INTO v_met, v_note
    FROM edu_site_daily_goals g
    WHERE g.profile = v_profile AND g.goal_date = v_date AND g.task_title = r.task_name;

    patch := jsonb_build_object(
      'verification_status', CASE WHEN v_met THEN 'verified' ELSE 'failed' END,
      'verified_at', v_now,
      'verification_note', v_note
    );

    IF r.is_checklist THEN
      chk := jsonb_set(chk, ARRAY[r.task_name], COALESCE(chk->r.task_name, '{}'::jsonb) || patch, true);
    ELSE
      req := jsonb_set(req, ARRAY[r.task_name], COALESCE(req->r.task_name, '{}'::jsonb) || patch, true);
    END IF;

    v_results := v_results || jsonb_build_array(jsonb_build_object(
      'task_title', r.task_name,
      'section', v_section,
      'metric', v_metric,
      'target', v_target,
      'measured_value', v_measured,
      'baseline_value', v_base,
      'goal_met', v_met,
      'note', v_note
    ));
  END LOOP;

  UPDATE user_data
  SET
    required_tasks = req,
    checklist_items = chk,
    last_updated = v_now
  WHERE profile = v_profile;

  PERFORM af_maybe_complete_edu_site_checker_run(v_profile);

  RETURN v_results;
END;
$$;

GRANT EXECUTE ON FUNCTION af_eval_edu_site_goal(text, text, date) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_upsert_edu_site_progress.sql
-- -----------------------------------------------------------------------------
-- Scraper entrypoint: check caller, store snapshot, evaluate daily goals.
-- POST /rest/v1/rpc/af_upsert_edu_site_progress
-- Headers: apikey: <anon key>, Authorization: Bearer <scraper's Supabase Auth access token>
-- Body: { "p_site_kind":"rallye_lecture", "p_raw":{...} }
-- Vault secret: edu_site_scraper_email (the scraper's Supabase Auth account email)

DROP FUNCTION IF EXISTS af_upsert_edu_site_progress(text, text, jsonb, text, jsonb, text, text);

CREATE OR REPLACE FUNCTION af_upsert_edu_site_progress(
  p_site_kind text,
  p_raw jsonb,
  p_profile text DEFAULT NULL,
  p_metrics jsonb DEFAULT NULL,
  p_value_mode text DEFAULT NULL,
  p_source text DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, vault
AS $$
DECLARE
  v_scraper_email text;
  v_kind text := lower(btrim(COALESCE(p_site_kind, '')));
  v_raw jsonb := COALESCE(p_raw, '{}'::jsonb);
  v_profile text;
  v_extracted jsonb;
  v_metrics jsonb;
  v_mode text;
  v_metric text;
  v_today_key text;
  v_current numeric;
  v_baseline numeric;
  v_snap_at timestamp(3);
  v_snap_date date;
  v_source text;
  v_id bigint;
  v_goals jsonb;
  v_toronto_now timestamp(3) := (NOW() AT TIME ZONE 'America/Toronto');
BEGIN
  IF v_kind = '' THEN
    RAISE EXCEPTION 'p_site_kind is required';
  END IF;

  -- Caller must be signed in as the scraper's own account (Bearer = its access token).
  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'Sign in required';
  END IF;

  SELECT decrypted_secret INTO v_scraper_email
  FROM vault.decrypted_secrets
  WHERE name = 'edu_site_scraper_email'
  LIMIT 1;

  IF v_scraper_email IS NULL OR btrim(v_scraper_email) = '' THEN
    RAISE EXCEPTION 'Edu site scraper email not configured in Vault (secret edu_site_scraper_email)';
  END IF;
  IF lower(btrim(COALESCE(auth.jwt() ->> 'email', ''))) IS DISTINCT FROM lower(btrim(v_scraper_email)) THEN
    RAISE EXCEPTION 'Not allowed for this account';
  END IF;

  v_profile := upper(btrim(COALESCE(NULLIF(btrim(COALESCE(p_profile, '')), ''), COALESCE(v_raw->>'student', ''))));
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile (use AM/BM/TE in p_profile or p_raw.student): %', v_profile;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM user_data WHERE profile = v_profile) THEN
    RAISE EXCEPTION 'Unknown profile: %', v_profile;
  END IF;

  v_extracted := af_edu_site_extract_metrics(v_kind, v_raw, p_metrics, p_value_mode);
  v_metrics := COALESCE(v_extracted->'metrics', '{}'::jsonb);
  v_mode := COALESCE(v_extracted->>'value_mode', 'cumulative');

  -- Snapshot time: scraped_at (UTC) -> Toronto wall, else now
  IF NULLIF(btrim(COALESCE(v_raw->>'scraped_at', '')), '') IS NOT NULL THEN
    BEGIN
      v_snap_at := ((v_raw->>'scraped_at')::timestamptz AT TIME ZONE 'America/Toronto');
    EXCEPTION WHEN OTHERS THEN
      v_snap_at := v_toronto_now;
    END;
  ELSE
    v_snap_at := v_toronto_now;
  END IF;
  v_snap_date := v_snap_at::date;

  v_source := NULLIF(btrim(COALESCE(p_source, '')), '');
  IF v_source IS NULL THEN
    v_source := NULLIF(btrim(COALESCE(v_raw->>'source_url', '')), '');
  END IF;

  -- Compute *_today vs latest prior calendar day (not same-day). Missing baseline => omit *_today.
  IF v_mode = 'cumulative' THEN
    FOR v_metric IN
      SELECT m
      FROM unnest(ARRAY['books', 'feathers', 'sessions', 'minutes', 'value']) AS m
      WHERE v_metrics ? m
        AND (v_metrics->>m) ~ '^-?[0-9]+(\.[0-9]+)?$'
    LOOP
      v_current := (v_metrics->>v_metric)::numeric;
      SELECT CASE
        WHEN (s.metrics->>v_metric) ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (s.metrics->>v_metric)::numeric
        ELSE NULL
      END
        INTO v_baseline
      FROM edu_site_progress_snapshots s
      WHERE s.profile = v_profile
        AND lower(s.site_kind) = v_kind
        AND s.snapshot_date < v_snap_date
      ORDER BY s.snapshot_date DESC, s.id DESC
      LIMIT 1;

      IF v_baseline IS NOT NULL THEN
        v_today_key := v_metric || '_today';
        v_metrics := v_metrics || jsonb_build_object(v_today_key, v_current - v_baseline);
      END IF;
    END LOOP;
  END IF;

  INSERT INTO edu_site_progress_snapshots (
    profile, site_kind, snapshot_at, snapshot_date, metrics, value_mode, source, raw
  ) VALUES (
    v_profile, v_kind, v_snap_at, v_snap_date, v_metrics, v_mode, v_source, v_raw
  )
  ON CONFLICT (profile, site_kind, snapshot_date) DO UPDATE SET
    snapshot_at = EXCLUDED.snapshot_at,
    metrics = EXCLUDED.metrics,
    value_mode = EXCLUDED.value_mode,
    source = EXCLUDED.source,
    raw = EXCLUDED.raw
  RETURNING id INTO v_id;

  v_goals := af_eval_edu_site_goal(v_profile, v_kind, v_snap_date);

  RETURN jsonb_build_object(
    'profile', v_profile,
    'snapshot_id', v_id,
    'snapshot_date', to_char(v_snap_date, 'YYYY-MM-DD'),
    'metrics', v_metrics,
    'value_mode', v_mode,
    'goals', COALESCE(v_goals, '[]'::jsonb)
  );
END;
$$;

-- Signed-in scraper only (no anon). Old 7-arg overload is dropped above.
GRANT EXECUTE ON FUNCTION af_upsert_edu_site_progress(text, jsonb, text, jsonb, text, text)
  TO authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_list_edu_site_check_tasks.sql
-- -----------------------------------------------------------------------------
-- Call site: EduSiteChecker Cursor Automation after webhook ping.
-- POST /rest/v1/rpc/af_list_edu_site_check_tasks {"p_profile":"AM","p_date":"2026-11-10"}
-- Returns visible-today required/checklist rows that have verify_kind in web_assignments (see display_days / hidedays on the assignment).
-- After the daily webhook, only rows the kid already marked done/complete are included — that is the set to verify.

DROP FUNCTION IF EXISTS af_list_edu_site_check_tasks(text, date);

CREATE OR REPLACE FUNCTION af_list_edu_site_check_tasks(
  p_profile text,
  p_date date DEFAULT NULL
)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH v_date AS (
    SELECT COALESCE(
      p_date,
      (NOW() AT TIME ZONE 'America/Toronto')::date
    ) AS d
  ),
  rows AS (
    SELECT
      t.task_name,
      t.is_checklist,
      lower(t.completion_status) AS completion_status,
      wa.section,
      wa.verify_kind,
      wa.verify_params,
      COALESCE(
        CASE
          WHEN t.is_checklist THEN ud.checklist_items->t.task_name->>'verification_status'
          ELSE ud.required_tasks->t.task_name->>'verification_status'
        END,
        'pending'
      ) AS verification_status
    FROM af_get_tasks_required(p_profile) AS t
    CROSS JOIN v_date
    LEFT JOIN user_data ud ON ud.profile = p_profile
    INNER JOIN web_assignments wa
      ON wa.profile = p_profile
      AND wa.title = t.task_name
      AND wa.section = CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END
      AND wa.enabled
    WHERE btrim(COALESCE(wa.verify_kind, '')) <> ''
      AND lower(t.completion_status) IN ('complete', 'done')
  )
  SELECT COALESCE(
    jsonb_agg(
      jsonb_build_object(
        'task_name', r.task_name,
        'is_checklist', r.is_checklist,
        'section', r.section,
        'verify_kind', r.verify_kind,
        'verify_params', COALESCE(r.verify_params, '{}'::jsonb),
        'verification_status', r.verification_status
      )
      ORDER BY r.is_checklist, r.task_name
    ),
    '[]'::jsonb
  )
  FROM rows r;
$$;

GRANT EXECUTE ON FUNCTION af_list_edu_site_check_tasks(text, date) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_edu_sites_checkoff.sql
-- -----------------------------------------------------------------------------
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


-- -----------------------------------------------------------------------------
-- FILE: af_set_edu_site_checkoff.sql
-- -----------------------------------------------------------------------------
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


-- -----------------------------------------------------------------------------
-- FILE: af_confirm_edu_site_check_item.sql
-- -----------------------------------------------------------------------------
-- Call site: EduSiteChecker automation after checking a site.
-- POST .../rpc/af_confirm_edu_site_check_item
--   {"p_profile":"AM","p_task_name":"Read 2 Rallye books","p_is_checklist":true,"p_success":true,"p_note":"2 books today"}

DROP FUNCTION IF EXISTS af_confirm_edu_site_check_item(text, text, boolean, boolean, text);

CREATE OR REPLACE FUNCTION af_confirm_edu_site_check_item(
  p_profile text,
  p_task_name text,
  p_is_checklist boolean,
  p_success boolean,
  p_note text DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_status text := CASE WHEN p_success THEN 'verified' ELSE 'failed' END;
  v_now timestamptz := (NOW() AT TIME ZONE 'America/Toronto');
  v_date date := v_now::date;
  cur jsonb;
  patch jsonb;
  v_pending int;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF btrim(COALESCE(p_task_name, '')) = '' THEN
    RAISE EXCEPTION 'task_name required';
  END IF;

  IF p_is_checklist THEN
    SELECT COALESCE(checklist_items, '{}'::jsonb) INTO cur FROM user_data WHERE profile = v_profile;
    patch := COALESCE(cur->p_task_name, '{}'::jsonb) || jsonb_build_object(
      'verification_status', v_status,
      'verified_at', v_now,
      'verification_note', NULLIF(btrim(COALESCE(p_note, '')), '')
    );
    UPDATE user_data
    SET
      checklist_items = jsonb_set(cur, ARRAY[p_task_name], patch, true),
      last_updated = v_now
    WHERE profile = v_profile;
  ELSE
    SELECT COALESCE(required_tasks, '{}'::jsonb) INTO cur FROM user_data WHERE profile = v_profile;
    patch := COALESCE(cur->p_task_name, '{}'::jsonb) || jsonb_build_object(
      'verification_status', v_status,
      'verified_at', v_now,
      'verification_note', NULLIF(btrim(COALESCE(p_note, '')), '')
    );
    UPDATE user_data
    SET
      required_tasks = jsonb_set(cur, ARRAY[p_task_name], patch, true),
      last_updated = v_now
    WHERE profile = v_profile;
  END IF;

  SELECT count(*)::int INTO v_pending
  FROM jsonb_array_elements(af_list_edu_site_check_tasks(v_profile, v_date)) AS e(elem)
  WHERE COALESCE(e.elem->>'verification_status', 'pending') <> 'verified';

  UPDATE edu_site_checker_runs
  SET status = CASE WHEN COALESCE(v_pending, 0) > 0 THEN 'incomplete' ELSE 'complete' END
  WHERE profile = v_profile
    AND check_date = v_date;
END;
$$;

GRANT EXECUTE ON FUNCTION af_confirm_edu_site_check_item(text, text, boolean, boolean, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_confirm_edu_site_check_batch.sql
-- -----------------------------------------------------------------------------
-- Call site: EduSiteChecker automation — one POST after checking all sites for the day.
-- Body example:
-- {
--   "p_profile": "AM",
--   "p_results": [
--     {"task_name":"Read 2 Rallye books","is_checklist":true,"success":true,"note":null},
--     {"task_name":"Anton fractions","is_checklist":false,"success":false,"note":"0 exercises today"}
--   ],
--   "p_clear_marked_on_fail": true
-- }
-- When p_clear_marked_on_fail is true (default): failed checklist items get done=false;
-- failed required tasks get status=incomplete so the app shows what still needs work.

DROP FUNCTION IF EXISTS af_confirm_edu_site_check_batch(text, jsonb, boolean);

CREATE OR REPLACE FUNCTION af_confirm_edu_site_check_batch(
  p_profile text,
  p_results jsonb,
  p_clear_marked_on_fail boolean DEFAULT true
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_now timestamptz := (NOW() AT TIME ZONE 'America/Toronto');
  v_date date := v_now::date;
  elem jsonb;
  v_name text;
  v_is_checklist boolean;
  v_success boolean;
  v_note text;
  v_status text;
  req jsonb;
  chk jsonb;
  patch jsonb;
  v_verified int := 0;
  v_failed int := 0;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF p_results IS NULL OR jsonb_typeof(p_results) <> 'array' THEN
    RAISE EXCEPTION 'p_results must be a JSON array';
  END IF;

  SELECT COALESCE(required_tasks, '{}'::jsonb),
         COALESCE(checklist_items, '{}'::jsonb)
    INTO req, chk
  FROM user_data
  WHERE profile = v_profile
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Unknown profile: %', v_profile;
  END IF;

  FOR elem IN SELECT value FROM jsonb_array_elements(p_results)
  LOOP
    v_name := btrim(elem->>'task_name');
    IF v_name = '' THEN
      CONTINUE;
    END IF;
    v_is_checklist := COALESCE((elem->>'is_checklist')::boolean, false);
    v_success := COALESCE((elem->>'success')::boolean, false);
    v_note := NULLIF(btrim(COALESCE(elem->>'note', '')), '');
    v_status := CASE WHEN v_success THEN 'verified' ELSE 'failed' END;

    IF v_is_checklist THEN
      patch := COALESCE(chk->v_name, '{}'::jsonb) || jsonb_build_object(
        'verification_status', v_status,
        'verified_at', v_now,
        'verification_note', v_note
      );
      IF NOT v_success AND COALESCE(p_clear_marked_on_fail, true) THEN
        patch := patch || jsonb_build_object('done', false);
      END IF;
      chk := jsonb_set(chk, ARRAY[v_name], patch, true);
    ELSE
      patch := COALESCE(req->v_name, '{}'::jsonb) || jsonb_build_object(
        'verification_status', v_status,
        'verified_at', v_now,
        'verification_note', v_note
      );
      IF NOT v_success AND COALESCE(p_clear_marked_on_fail, true) THEN
        patch := patch || jsonb_build_object('status', 'incomplete');
      END IF;
      req := jsonb_set(req, ARRAY[v_name], patch, true);
    END IF;

    IF v_success THEN
      v_verified := v_verified + 1;
    ELSE
      v_failed := v_failed + 1;
    END IF;
  END LOOP;

  UPDATE user_data
  SET
    required_tasks = req,
    checklist_items = chk,
    last_updated = v_now
  WHERE profile = v_profile;

  UPDATE edu_site_checker_runs
  SET status = CASE
    WHEN EXISTS (
      SELECT 1
      FROM jsonb_array_elements(af_list_edu_site_check_tasks(v_profile, v_date)) AS e(item)
      WHERE COALESCE(item->>'verification_status', 'pending') <> 'verified'
    ) THEN 'incomplete'
    ELSE 'complete'
  END
  WHERE profile = v_profile
    AND check_date = v_date;

  RETURN jsonb_build_object(
    'verified', v_verified,
    'failed', v_failed,
    'profile', v_profile,
    'date', to_char(v_date, 'YYYY-MM-DD')
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_confirm_edu_site_check_batch(text, jsonb, boolean) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_maybe_enqueue_edu_site_checker.sql
-- -----------------------------------------------------------------------------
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


-- -----------------------------------------------------------------------------
-- FILE: af_confirm_edu_sites_all_done.sql
-- -----------------------------------------------------------------------------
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


-- -----------------------------------------------------------------------------
-- FILE: af_web_edu_site_verification.sql
-- -----------------------------------------------------------------------------
-- Parent reports: today's site-check tasks and verification_status from user_data (no Grok calls).

DROP FUNCTION IF EXISTS af_web_edu_site_verification(text);

CREATE OR REPLACE FUNCTION af_web_edu_site_verification(p_profile text)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  WITH rows AS (
    SELECT
      t.task_name,
      t.is_checklist,
      lower(t.completion_status) AS completion_status,
      wa.section,
      wa.verify_kind,
      COALESCE(
        CASE
          WHEN t.is_checklist THEN ud.checklist_items->t.task_name->>'verification_status'
          ELSE ud.required_tasks->t.task_name->>'verification_status'
        END,
        'none'
      ) AS verification_status,
      COALESCE(
        CASE
          WHEN t.is_checklist THEN ud.checklist_items->t.task_name->>'verification_note'
          ELSE ud.required_tasks->t.task_name->>'verification_note'
        END,
        ''
      ) AS verification_note,
      r.status AS run_status,
      COALESCE(r.webhook_send_count, 0) AS webhook_send_count
    FROM af_get_tasks_required(p_profile) AS t
    LEFT JOIN user_data ud ON ud.profile = p_profile
    INNER JOIN web_assignments wa
      ON wa.profile = upper(btrim(p_profile))
      AND wa.title = t.task_name
      AND wa.section = CASE WHEN t.is_checklist THEN 'checklist' ELSE 'required' END
      AND wa.enabled
    LEFT JOIN edu_site_checker_runs r
      ON r.profile = upper(btrim(p_profile))
      AND r.check_date = (NOW() AT TIME ZONE 'America/Toronto')::date
    WHERE btrim(COALESCE(wa.verify_kind, '')) <> ''
  ),
  agg AS (
    SELECT
      count(*)::int AS need_verify,
      count(*) FILTER (WHERE verification_status = 'verified')::int AS verified,
      count(*) FILTER (WHERE verification_status = 'failed')::int AS failed,
      count(*) FILTER (WHERE verification_status IN ('pending', 'none'))::int AS pending,
      max(run_status) AS run_status,
      max(webhook_send_count) AS webhook_send_count
    FROM rows
  )
  SELECT jsonb_build_object(
    'summary', (
      SELECT jsonb_build_object(
        'need_verify', a.need_verify,
        'verified', a.verified,
        'failed', a.failed,
        'pending', a.pending,
        'all_verified', a.need_verify > 0 AND a.verified = a.need_verify,
        'run_status', a.run_status,
        'webhook_send_count', COALESCE(a.webhook_send_count, 0)
      )
      FROM agg a
    ),
    'tasks', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object(
            'title', r.task_name,
            'is_checklist', r.is_checklist,
            'section', r.section,
            'verify_kind', r.verify_kind,
            'completion_status', r.completion_status,
            'verification_status', r.verification_status,
            'verification_note', NULLIF(btrim(r.verification_note), '')
          )
          ORDER BY r.is_checklist, r.task_name
        )
        FROM rows r
      ),
      '[]'::jsonb
    )
  );
$$;

GRANT EXECUTE ON FUNCTION af_web_edu_site_verification(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_maybe_advance_spelling_pools.sql
-- -----------------------------------------------------------------------------
-- Call sites: af_update_task_completion (required), af_update_tasks_checklist_items (mark done).
--
-- Summer spelling pool: when all visible required work for today is done, advance
-- engSpellingDrag and frSpellingDrag by 5 (mod pool size), at most once per calendar day (Toronto).
-- Games read these keys with ?pool=all|N&poolKey=... and do not write indices on session complete.

DROP FUNCTION IF EXISTS af_maybe_advance_spelling_pools(text);

CREATE OR REPLACE FUNCTION af_maybe_advance_spelling_pools(p_profile text)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  progress jsonb;
  all_done boolean;
  today text;
  cur jsonb;
  last_adv text;
  en_idx int;
  fr_idx int;
  pool_size int := 100;
  step int := 5;
BEGIN
  progress := af_get_required_progress_today(p_profile);
  all_done := COALESCE((progress->>'all_done')::boolean, false);
  IF NOT all_done THEN
    RETURN;
  END IF;

  today := to_char((NOW() AT TIME ZONE 'America/Toronto')::date, 'YYYY-MM-DD');

  SELECT COALESCE(game_indices, '{}'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;
  last_adv := cur->>'_spellingPoolAdvancedOn';
  IF last_adv = today THEN
    RETURN;
  END IF;

  en_idx := COALESCE((cur->>'engSpellingDrag')::int, 0);
  fr_idx := COALESCE((cur->>'frSpellingDrag')::int, 0);

  cur := jsonb_set(cur, ARRAY['engSpellingDrag'], to_jsonb((en_idx + step) % pool_size), true);
  cur := jsonb_set(cur, ARRAY['frSpellingDrag'], to_jsonb((fr_idx + step) % pool_size), true);
  cur := jsonb_set(cur, ARRAY['_spellingPoolAdvancedOn'], to_jsonb(today), true);

  UPDATE user_data
  SET
    game_indices = cur,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_maybe_advance_spelling_pools(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_enqueue_spelling_ocr_review.sql
-- -----------------------------------------------------------------------------
-- Call site: web/spell.html after the last spelling drawing is stored.
-- Fires once per profile, language, and day after that many OCR images are stored.
-- New photos end in -unverified until Grok scores them. See af_list_unverified_spelling.sql.
-- Vault secret spelling_ocr_webhook_bearer is the crsr_ token only (no "Bearer " prefix).

ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS jumble_scored BOOLEAN NOT NULL DEFAULT false;

CREATE OR REPLACE FUNCTION af_enqueue_spelling_ocr_review(
  p_profile text,
  p_language text,
  p_date date,
  p_expected_count int
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_prefix text;
  v_day text;
  v_count int;
  v_token text;
  v_body text;
  v_status int;
  v_claimed int;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language NOT IN ('eng', 'fr') THEN
    RAISE EXCEPTION 'Invalid language: %', p_language;
  END IF;
  IF p_date IS NULL OR COALESCE(p_expected_count, 0) < 1 THEN
    RETURN;
  END IF;

  v_prefix := CASE v_language WHEN 'eng' THEN 'EngSpellingOCR' ELSE 'FrSpellingOCR' END;
  v_day := to_char(p_date, 'YYYY-MM-DD');

  SELECT count(*) INTO v_count
  FROM image_uploads
  WHERE profile = v_profile
    AND task LIKE v_prefix || '-' || v_day || '-%';

  IF v_count < p_expected_count THEN
    RETURN;
  END IF;

  INSERT INTO spelling_dictation_reviews (profile, review_date, language, status, webhook_sent)
  VALUES (v_profile, p_date, v_language, 'incomplete', false)
  ON CONFLICT (profile, review_date, language) DO NOTHING;

  UPDATE spelling_dictation_reviews
  SET webhook_sent = true,
      jumble_scored = false
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language
    AND webhook_sent = false
    AND status IS DISTINCT FROM 'complete';

  GET DIAGNOSTICS v_claimed = ROW_COUNT;
  IF v_claimed = 0 THEN
    RETURN;
  END IF;

  SELECT decrypted_secret INTO v_token
  FROM vault.decrypted_secrets
  WHERE name = 'spelling_ocr_webhook_bearer'
  LIMIT 1;

  IF v_token IS NULL OR btrim(v_token) = '' THEN
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling_ocr_webhook_bearer not configured in Supabase Vault';
    RETURN;
  END IF;

  v_body := jsonb_build_object(
    'profile', v_profile,
    'language', v_language,
    'date', v_day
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
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling OCR webhook request failed: %', SQLERRM;
    RETURN;
  END;

  IF v_status IS NULL OR v_status < 200 OR v_status >= 300 THEN
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling OCR webhook returned status %', COALESCE(v_status, -1);
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_enqueue_spelling_ocr_review(text, text, date, int) TO authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_enqueue_spelling_paper_review.sql
-- -----------------------------------------------------------------------------
-- Call site: web/paper.html after the paper spelling list photo is stored.
-- One image holds the whole list. The webhook body includes kind "paper"
-- so the Grok automation can score each word on that single photo.
-- New photos end in -unverified until Grok scores them. See af_list_unverified_spelling.sql.
-- Vault secret spelling_ocr_webhook_bearer is the crsr_ token only (no "Bearer " prefix).

ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS jumble_scored BOOLEAN NOT NULL DEFAULT false;

DROP FUNCTION IF EXISTS af_enqueue_spelling_list_review(text, text, date, int);

CREATE OR REPLACE FUNCTION af_enqueue_spelling_paper_review(
  p_profile text,
  p_language text,
  p_date date,
  p_expected_count int
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_prefix text;
  v_day text;
  v_count int;
  v_token text;
  v_body text;
  v_status int;
  v_claimed int;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language NOT IN ('eng', 'fr') THEN
    RAISE EXCEPTION 'Invalid language: %', p_language;
  END IF;
  IF p_date IS NULL OR COALESCE(p_expected_count, 0) < 1 THEN
    RETURN;
  END IF;

  v_prefix := CASE v_language WHEN 'eng' THEN 'EngSpellingOCRPaper' ELSE 'FrSpellingOCRPaper' END;
  v_day := to_char(p_date, 'YYYY-MM-DD');

  SELECT count(*) INTO v_count
  FROM image_uploads
  WHERE profile = v_profile
    AND task LIKE v_prefix || '-' || v_day || '-%';

  IF v_count < p_expected_count THEN
    RETURN;
  END IF;

  INSERT INTO spelling_dictation_reviews (profile, review_date, language, status, webhook_sent)
  VALUES (v_profile, p_date, v_language, 'incomplete', false)
  ON CONFLICT (profile, review_date, language) DO NOTHING;

  UPDATE spelling_dictation_reviews
  SET webhook_sent = true,
      jumble_scored = false
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language
    AND webhook_sent = false
    AND status IS DISTINCT FROM 'complete';

  GET DIAGNOSTICS v_claimed = ROW_COUNT;
  IF v_claimed = 0 THEN
    RETURN;
  END IF;

  SELECT decrypted_secret INTO v_token
  FROM vault.decrypted_secrets
  WHERE name = 'spelling_ocr_webhook_bearer'
  LIMIT 1;

  IF v_token IS NULL OR btrim(v_token) = '' THEN
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling_ocr_webhook_bearer not configured in Supabase Vault';
    RETURN;
  END IF;

  v_body := jsonb_build_object(
    'profile', v_profile,
    'language', v_language,
    'date', v_day,
    'kind', 'paper'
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
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling list webhook request failed: %', SQLERRM;
    RETURN;
  END;

  IF v_status IS NULL OR v_status < 200 OR v_status >= 300 THEN
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling list webhook returned status %', COALESCE(v_status, -1);
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_enqueue_spelling_paper_review(text, text, date, int) TO authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_spelling_xtra_status.sql
-- -----------------------------------------------------------------------------
-- Call site: web/map.html and web/xtra.html.
-- The extra task completes itself when every OCR photo is scored correct and Grok
-- never wrote a review list. It also completes when the current extra round is all correct.
-- A paper photo (EngSpellingOCRPaper / FrSpellingOCRPaper) counts as that day's OCR paper.
-- Paper extra is one sheet photo, task ...-rNN-sheet-word|word-status.
-- Screen extra is one drawing per copy, task ...-rNN-01-word-status, three copies of each word.
-- A review list appears only when Grok calls af_set_spelling_xtra_words.
-- A jumble score (af_score_spelling_jumble) is immediate: jumble_scored skips photo review.

DROP FUNCTION IF EXISTS af_get_spelling_copy_status(text, text, date);
DROP FUNCTION IF EXISTS af_enqueue_spelling_copy_review(text, text, date, int);
DROP FUNCTION IF EXISTS af_mark_spelling_copy_complete(text, text, date);

ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS words JSONB;
ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS xtra_round INT;
ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS xtra_sent_round INT NOT NULL DEFAULT 0;
ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS jumble_scored BOOLEAN NOT NULL DEFAULT false;

CREATE OR REPLACE FUNCTION spelling_photo_kind(p_status text)
RETURNS text
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT CASE
    WHEN p_status IS NULL THEN 'unknown'
    WHEN p_status IN ('✓', 'checkmark') OR lower(p_status) IN ('correct', 'checkmark') THEN 'correct'
    WHEN lower(p_status) = 'unverified' THEN 'unverified'
    WHEN lower(p_status) IN ('x', 'incorrect') THEN 'incorrect'
    ELSE 'unknown'
  END;
$$;

CREATE OR REPLACE FUNCTION af_get_spelling_xtra_status(
  p_profile text,
  p_language text,
  p_date date
)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_day text;
  v_ocr_prefix text;
  v_paper_prefix text;
  v_xtra_prefix text;
  v_title text;
  v_label text;
  v_ocr_re text;
  v_paper_re text;
  v_sheet text;
  v_xtra_re text;
  v_ocr_complete boolean := false;
  v_jumble boolean := false;
  v_ocr_unverified boolean := false;
  v_ocr_incorrect boolean := false;
  v_raw_ocr int := 0;
  v_parsed_ocr int := 0;
  v_words jsonb;
  v_round int;
  v_sent int := 0;
  v_photos jsonb := '[]'::jsonb;
  v_practice jsonb := '[]'::jsonb;
  v_round_unverified boolean := false;
  v_all_correct boolean := true;
  v_any_missing boolean := false;
  v_item jsonb;
  v_i int;
  v_word text;
  v_n int;
  v_filled int;
  v_kinds text[];
  v_message_wait text := 'Your spelling is still being checked. Try again in a minute.';
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language = 'eng' THEN
    v_ocr_prefix := 'EngSpellingOCR';
    v_paper_prefix := 'EngSpellingOCRPaper';
    v_xtra_prefix := 'EngSpellingOCRXtra';
    v_title := 'Spelling';
    v_label := 'English';
  ELSIF v_language = 'fr' THEN
    v_ocr_prefix := 'FrSpellingOCR';
    v_paper_prefix := 'FrSpellingOCRPaper';
    v_xtra_prefix := 'FrSpellingOCRXtra';
    v_title := 'Dictée';
    v_label := 'French';
  ELSE
    RAISE EXCEPTION 'Invalid language: %', p_language;
  END IF;

  IF p_date IS NULL THEN
    p_date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  END IF;
  v_day := to_char(p_date, 'YYYY-MM-DD');
  v_ocr_re := '^(?:Eng|Fr)SpellingOCR-' || v_day || '-([0-9]+)-(.+)-(unverified|X|x|✓|checkmark|correct|incorrect)$';
  v_paper_re := '^(?:Eng|Fr)SpellingOCRPaper-' || v_day || '-(.+)-(unverified|X|x|✓|checkmark|correct|incorrect)$';

  SELECT lower(COALESCE(required_tasks -> v_title ->> 'status', '')) IN ('complete', 'done')
    INTO v_ocr_complete
  FROM user_data
  WHERE profile = v_profile;
  v_ocr_complete := COALESCE(v_ocr_complete, false);

  IF NOT v_ocr_complete THEN
    RETURN jsonb_build_object(
      'phase', 'need_ocr',
      'language', v_language,
      'label', v_label,
      'message', 'Complete ' || v_title || ' first.',
      'round', NULL,
      'expectedCount', NULL,
      'words', '[]'::jsonb
    );
  END IF;

  SELECT COALESCE(jumble_scored, false), words, COALESCE(xtra_round, 1)
    INTO v_jumble, v_words, v_round
  FROM spelling_dictation_reviews
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language;

  IF v_jumble THEN
    -- When jumble_scored is true, all incorrect words were already practiced 3 times within the jumble game.
    -- No additional xtra practice is needed, regardless of whether there were incorrect words.
    RETURN jsonb_build_object(
      'phase', 'perfect', 'language', v_language, 'label', v_label,
      'message', '', 'round', NULL, 'expectedCount', NULL, 'words', '[]'::jsonb
    );
  END IF;

  SELECT count(*) INTO v_raw_ocr
  FROM image_uploads
  WHERE profile = v_profile
    AND (
      task LIKE v_ocr_prefix || '-' || v_day || '-%'
      OR task LIKE v_paper_prefix || '-' || v_day || '-%'
    );

  SELECT COALESCE(jsonb_agg(jsonb_build_object('kind', spelling_photo_kind(status))), '[]'::jsonb)
    INTO v_photos
  FROM (
    SELECT (regexp_match(task, v_ocr_re))[3] AS status
    FROM image_uploads
    WHERE profile = v_profile
      AND task LIKE v_ocr_prefix || '-' || v_day || '-%'
    UNION ALL
    SELECT (regexp_match(task, v_paper_re))[2]
    FROM image_uploads
    WHERE profile = v_profile
      AND task LIKE v_paper_prefix || '-' || v_day || '-%'
  ) parsed
  WHERE status IS NOT NULL;

  v_parsed_ocr := COALESCE(jsonb_array_length(v_photos), 0);
  FOR v_i IN 0 .. v_parsed_ocr - 1 LOOP
    v_word := v_photos -> v_i ->> 'kind';
    IF v_word IN ('unverified', 'unknown') THEN
      v_ocr_unverified := true;
    ELSIF v_word = 'incorrect' THEN
      v_ocr_incorrect := true;
    END IF;
  END LOOP;

  IF v_ocr_unverified OR v_raw_ocr > v_parsed_ocr THEN
    RETURN jsonb_build_object(
      'phase', 'waiting', 'language', v_language, 'label', v_label,
      'message', v_message_wait, 'round', NULL, 'expectedCount', NULL, 'words', '[]'::jsonb
    );
  END IF;

  SELECT words, xtra_round, COALESCE(xtra_sent_round, 0)
    INTO v_words, v_round, v_sent
  FROM spelling_dictation_reviews
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language;

  IF v_words IS NULL OR jsonb_typeof(v_words) <> 'array' OR jsonb_array_length(v_words) = 0 THEN
    IF v_ocr_incorrect THEN
      RETURN jsonb_build_object(
        'phase', 'waiting', 'language', v_language, 'label', v_label,
        'message', v_message_wait, 'round', NULL, 'expectedCount', NULL, 'words', '[]'::jsonb
      );
    END IF;
    RETURN jsonb_build_object(
      'phase', 'perfect', 'language', v_language, 'label', v_label,
      'message', '', 'round', NULL, 'expectedCount', NULL, 'words', '[]'::jsonb
    );
  END IF;

  v_round := COALESCE(v_round, 1);
  v_xtra_re := '^(?:Eng|Fr)SpellingOCRXtra-' || v_day || '-r' || lpad(v_round::text, 2, '0')
    || '-sheet-.+-(unverified|X|x|✓|checkmark|correct|incorrect)$';

  SELECT spelling_photo_kind((regexp_match(task, v_xtra_re))[1])
    INTO v_sheet
  FROM image_uploads
  WHERE profile = v_profile
    AND task LIKE v_xtra_prefix || '-' || v_day || '-r' || lpad(v_round::text, 2, '0') || '-sheet-%'
    AND regexp_match(task, v_xtra_re) IS NOT NULL
  ORDER BY id DESC
  LIMIT 1;

  IF v_sheet = 'correct' THEN
    RETURN jsonb_build_object(
      'phase', 'perfect', 'language', v_language, 'label', v_label,
      'message', '', 'round', v_round, 'expectedCount', NULL, 'words', '[]'::jsonb
    );
  END IF;

  IF v_sheet = 'unverified' AND v_sent < v_round THEN
    RETURN jsonb_build_object(
      'phase', 'pending_submit', 'language', v_language, 'label', v_label,
      'message', v_message_wait, 'round', v_round, 'expectedCount', 1, 'words', '[]'::jsonb
    );
  END IF;

  IF v_sheet IS NULL THEN
    v_xtra_re := '^(?:Eng|Fr)SpellingOCRXtra-' || v_day || '-r' || lpad(v_round::text, 2, '0')
      || '-([0-9]+)-(.+)-(unverified|X|x|✓|checkmark|correct|incorrect)$';

    SELECT COALESCE(jsonb_agg(jsonb_build_object(
             'n', m[1]::int,
             'word', m[2],
             'kind', spelling_photo_kind(m[3])
           )), '[]'::jsonb)
      INTO v_photos
    FROM (
      SELECT regexp_match(task, v_xtra_re) AS m
      FROM image_uploads
      WHERE profile = v_profile
        AND task LIKE v_xtra_prefix || '-' || v_day || '-r' || lpad(v_round::text, 2, '0') || '-%'
        AND task NOT LIKE v_xtra_prefix || '-' || v_day || '-r' || lpad(v_round::text, 2, '0') || '-sheet-%'
    ) parsed
    WHERE m IS NOT NULL;

    FOR v_i IN 0 .. jsonb_array_length(v_words) - 1 LOOP
      v_word := v_words ->> v_i;
      v_filled := 0;
      v_kinds := ARRAY['missing', 'missing', 'missing'];
      FOR v_n IN 0 .. COALESCE(jsonb_array_length(v_photos), 0) - 1 LOOP
        v_item := v_photos -> v_n;
        IF v_item->>'word' IS DISTINCT FROM v_word THEN
          CONTINUE;
        END IF;
        IF (v_item->>'n')::int BETWEEN 1 AND 3 AND v_kinds[(v_item->>'n')::int] = 'missing' THEN
          v_kinds[(v_item->>'n')::int] := v_item->>'kind';
          v_filled := v_filled + 1;
        END IF;
      END LOOP;

      IF v_filled = 3
         AND v_kinds[1] = 'correct' AND v_kinds[2] = 'correct' AND v_kinds[3] = 'correct' THEN
        CONTINUE;
      END IF;

      v_all_correct := false;
      IF v_filled < 3 THEN
        v_any_missing := true;
        v_practice := v_practice || jsonb_build_array(jsonb_build_object(
          'word', v_word,
          'round', v_round,
          'copies', jsonb_build_array(
            jsonb_build_object('n', 1, 'status', v_kinds[1]),
            jsonb_build_object('n', 2, 'status', v_kinds[2]),
            jsonb_build_object('n', 3, 'status', v_kinds[3])
          )
        ));
      ELSIF v_kinds[1] IN ('unverified', 'unknown')
            OR v_kinds[2] IN ('unverified', 'unknown')
            OR v_kinds[3] IN ('unverified', 'unknown') THEN
        v_round_unverified := true;
      END IF;
    END LOOP;

    IF v_all_correct AND COALESCE(jsonb_array_length(v_photos), 0) > 0 THEN
      RETURN jsonb_build_object(
        'phase', 'perfect', 'language', v_language, 'label', v_label,
        'message', '', 'round', v_round, 'expectedCount', NULL, 'words', '[]'::jsonb
      );
    END IF;

    IF v_any_missing OR COALESCE(jsonb_array_length(v_photos), 0) = 0 THEN
      IF NOT v_any_missing THEN
        FOR v_i IN 0 .. jsonb_array_length(v_words) - 1 LOOP
          v_practice := v_practice || jsonb_build_array(jsonb_build_object(
            'word', v_words ->> v_i,
            'round', v_round,
            'copies', jsonb_build_array(
              jsonb_build_object('n', 1, 'status', 'missing'),
              jsonb_build_object('n', 2, 'status', 'missing'),
              jsonb_build_object('n', 3, 'status', 'missing')
            )
          ));
        END LOOP;
      END IF;
      RETURN jsonb_build_object(
        'phase', 'practice', 'language', v_language, 'label', v_label,
        'message', '', 'round', v_round, 'expectedCount', NULL, 'words', v_practice
      );
    END IF;

    IF v_round_unverified AND v_sent < v_round THEN
      RETURN jsonb_build_object(
        'phase', 'pending_submit', 'language', v_language, 'label', v_label,
        'message', v_message_wait, 'round', v_round,
        'expectedCount', jsonb_array_length(v_words) * 3,
        'words', '[]'::jsonb
      );
    END IF;
  END IF;

  RETURN jsonb_build_object(
    'phase', 'waiting', 'language', v_language, 'label', v_label,
    'message', v_message_wait, 'round', v_round, 'expectedCount', NULL, 'words', '[]'::jsonb
  );
END;
$$;

GRANT EXECUTE ON FUNCTION spelling_photo_kind(text) TO anon, authenticated, service_role;
GRANT EXECUTE ON FUNCTION af_get_spelling_xtra_status(text, text, date) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_list_unverified_spelling.sql
-- -----------------------------------------------------------------------------
-- Call site: the Grok spelling automation.
-- Returns unverified photos for one profile, language, and date.
-- p_kind is 'ocr', 'paper', or 'xtra'.
-- An ocr row is one photo of one word.
-- A paper row is one photo of the whole list. words is that list in order.
-- An xtra paper row has mode "paper", one image, and words (each written 3 times).
-- An xtra screen row has mode "screen", one image, and a single word copy number n.

CREATE OR REPLACE FUNCTION af_list_unverified_spelling(
  p_profile text,
  p_language text,
  p_date date,
  p_kind text
)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_kind text := lower(trim(COALESCE(p_kind, 'ocr')));
  v_prefix text;
  v_day text;
  v_re text;
  v_rows jsonb;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language = 'eng' AND v_kind = 'ocr' THEN
    v_prefix := 'EngSpellingOCR';
  ELSIF v_language = 'fr' AND v_kind = 'ocr' THEN
    v_prefix := 'FrSpellingOCR';
  ELSIF v_language = 'eng' AND v_kind = 'paper' THEN
    v_prefix := 'EngSpellingOCRPaper';
  ELSIF v_language = 'fr' AND v_kind = 'paper' THEN
    v_prefix := 'FrSpellingOCRPaper';
  ELSIF v_language = 'eng' AND v_kind = 'xtra' THEN
    v_prefix := 'EngSpellingOCRXtra';
  ELSIF v_language = 'fr' AND v_kind = 'xtra' THEN
    v_prefix := 'FrSpellingOCRXtra';
  ELSE
    RAISE EXCEPTION 'Invalid language or kind: % %', p_language, p_kind;
  END IF;

  IF p_date IS NULL THEN
    p_date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  END IF;
  v_day := to_char(p_date, 'YYYY-MM-DD');

  IF v_kind = 'ocr' THEN
    v_re := '^(?:Eng|Fr)SpellingOCR-' || v_day || '-([0-9]+)-(.+)-unverified$';
    SELECT COALESCE(jsonb_agg(jsonb_build_object(
             'id', id,
             'task', task,
             'word', m[2],
             'n', m[1]::int,
             'round', NULL,
             'image', image
           ) ORDER BY m[1]::int), '[]'::jsonb)
      INTO v_rows
    FROM (
      SELECT id, task, image, regexp_match(task, v_re) AS m
      FROM image_uploads
      WHERE profile = v_profile
        AND task LIKE v_prefix || '-' || v_day || '-%-unverified'
    ) parsed
    WHERE m IS NOT NULL;
  ELSIF v_kind = 'paper' THEN
    v_re := '^(?:Eng|Fr)SpellingOCRPaper-' || v_day || '-(.+)-unverified$';
    SELECT COALESCE(jsonb_agg(jsonb_build_object(
             'id', id,
             'task', task,
             'words', to_jsonb(string_to_array(m[1], '|')),
             'image', image
           ) ORDER BY id), '[]'::jsonb)
      INTO v_rows
    FROM (
      SELECT id, task, image, regexp_match(task, v_re) AS m
      FROM image_uploads
      WHERE profile = v_profile
        AND task LIKE v_prefix || '-' || v_day || '-%-unverified'
    ) parsed
    WHERE m IS NOT NULL;
  ELSE
    v_re := '^(?:Eng|Fr)SpellingOCRXtra-' || v_day || '-r([0-9]+)-sheet-(.+)-unverified$';
    SELECT COALESCE(jsonb_agg(jsonb_build_object(
             'id', id,
             'task', task,
             'mode', 'paper',
             'words', to_jsonb(string_to_array(m[2], '|')),
             'round', m[1]::int,
             'image', image
           ) ORDER BY m[1]::int, id), '[]'::jsonb)
      INTO v_rows
    FROM (
      SELECT id, task, image, regexp_match(task, v_re) AS m
      FROM image_uploads
      WHERE profile = v_profile
        AND task LIKE v_prefix || '-' || v_day || '-%-unverified'
    ) parsed
    WHERE m IS NOT NULL;

    v_re := '^(?:Eng|Fr)SpellingOCRXtra-' || v_day || '-r([0-9]+)-([0-9]+)-(.+)-unverified$';
    SELECT COALESCE(v_rows, '[]'::jsonb) || COALESCE(jsonb_agg(jsonb_build_object(
             'id', id,
             'task', task,
             'mode', 'screen',
             'word', m[3],
             'n', m[2]::int,
             'round', m[1]::int,
             'image', image
           ) ORDER BY m[1]::int, m[2]::int), '[]'::jsonb)
      INTO v_rows
    FROM (
      SELECT id, task, image, regexp_match(task, v_re) AS m
      FROM image_uploads
      WHERE profile = v_profile
        AND task LIKE v_prefix || '-' || v_day || '-%-unverified'
        AND task NOT LIKE '%-sheet-%'
    ) parsed
    WHERE m IS NOT NULL;
  END IF;

  RETURN COALESCE(v_rows, '[]'::jsonb);
END;
$$;

GRANT EXECUTE ON FUNCTION af_list_unverified_spelling(text, text, date, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_score_spelling_photos.sql
-- -----------------------------------------------------------------------------
-- Call site: the Grok spelling automation, after it has compared each image to its word.
-- p_scores is a JSON array of {"id": <image_uploads.id>, "correct": true|false}.
-- A paper sheet (one photo of the whole list) also sends "missed": ["word", ...]
-- for the words that were wrong. Screen photos omit "missed"; each photo is one word.
-- The first score changes a task that still ends in -unverified.
-- The same call corrects a photo already marked -✓ or -X when that photo's date is
-- today in America/Toronto. Send the same {"id","correct"} object again.
-- To correct by word, send {"profile","language","word","correct"} with no id.
-- Example: {"profile":"AM","language":"eng","word":"glasses","correct":true}
-- Photos from earlier days stay as they are.
-- Correcting an English or French spelling photo rewrites today's extra-practice
-- list, including a jumble list when the call names the word. A word that is no
-- longer wrong is not practised three times. An id correction leaves a jumble
-- list alone and rebuilds the list from the photos instead.
-- Returns how many photos were scored or corrected.

CREATE OR REPLACE FUNCTION af_score_spelling_photos(p_scores jsonb)
RETURNS int
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_item jsonb;
  v_i int;
  v_j int;
  v_id bigint;
  v_correct boolean;
  v_missed jsonb;
  v_stored jsonb;
  v_word text;
  v_updated int := 0;
  v_one int;
  v_task text;
  v_profile text;
  v_today text;
  v_date date;
  v_prefix text;
  v_language text;
  v_was_scored boolean;
  v_list_photo boolean;
  v_words jsonb;
  v_ocr_re text;
  v_paper_re text;
BEGIN
  IF p_scores IS NULL OR jsonb_typeof(p_scores) <> 'array' THEN
    RAISE EXCEPTION 'p_scores must be a JSON array';
  END IF;

  v_date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  v_today := to_char(v_date, 'YYYY-MM-DD');

  FOR v_i IN 0 .. jsonb_array_length(p_scores) - 1 LOOP
    v_item := p_scores -> v_i;
    v_correct := COALESCE((v_item->>'correct')::boolean, false);
    v_missed := v_item -> 'missed';
    v_stored := NULL;
    v_task := NULL;
    v_profile := NULL;
    v_id := NULL;
    IF NULLIF(btrim(v_item->>'id'), '') IS NOT NULL THEN
      v_id := (v_item->>'id')::bigint;
    END IF;

    IF v_id IS NULL AND NULLIF(btrim(v_item->>'word'), '') IS NOT NULL THEN
      v_word := btrim(v_item->>'word');
      v_profile := upper(btrim(COALESCE(v_item->>'profile', '')));
      v_language := lower(btrim(COALESCE(v_item->>'language', 'eng')));
      IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
        RAISE EXCEPTION 'Invalid profile: %', v_item->>'profile';
      END IF;
      IF v_language NOT IN ('eng', 'fr') THEN
        RAISE EXCEPTION 'Invalid language: %', v_item->>'language';
      END IF;
      v_prefix := CASE WHEN v_language = 'fr' THEN 'Fr' ELSE 'Eng' END;

      UPDATE image_uploads iu
      SET task = regexp_replace(iu.task, '-(unverified|X|x|✓|checkmark|correct|incorrect)$', CASE WHEN v_correct THEN '-✓' ELSE '-X' END)
      WHERE iu.profile = v_profile
        AND iu.task ~ ('^' || v_prefix || 'SpellingOCR-' || v_today || '-[0-9]+-.+-(X|x|✓|checkmark|correct|incorrect)$')
        AND lower((regexp_match(iu.task, '^' || v_prefix || 'SpellingOCR-' || v_today || '-[0-9]+-(.+)-(?:X|x|✓|checkmark|correct|incorrect)$'))[1]) = lower(v_word);
      GET DIAGNOSTICS v_one = ROW_COUNT;
      v_updated := v_updated + v_one;

      IF v_correct THEN
        UPDATE image_uploads iu
        SET missed_words = COALESCE((
              SELECT jsonb_agg(to_jsonb(btrim(elem.word)) ORDER BY elem.ord)
              FROM jsonb_array_elements_text(iu.missed_words) WITH ORDINALITY AS elem(word, ord)
              WHERE btrim(elem.word) <> ''
                AND lower(btrim(elem.word)) <> lower(v_word)
            ), '[]'::jsonb),
            task = CASE
              WHEN NOT EXISTS (
                SELECT 1
                FROM jsonb_array_elements_text(iu.missed_words) AS left_behind(word)
                WHERE btrim(left_behind.word) <> ''
                  AND lower(btrim(left_behind.word)) <> lower(v_word)
              ) THEN regexp_replace(iu.task, '-(unverified|X|x|✓|checkmark|correct|incorrect)$', '-✓')
              ELSE iu.task
            END
        WHERE iu.profile = v_profile
          AND iu.task ~ ('^' || v_prefix || 'SpellingOCRPaper-' || v_today || '-.+-(X|x|✓|checkmark|correct|incorrect)$')
          AND iu.missed_words IS NOT NULL
          AND jsonb_typeof(iu.missed_words) = 'array'
          AND EXISTS (
            SELECT 1
            FROM jsonb_array_elements_text(iu.missed_words) AS listed(word)
            WHERE lower(btrim(listed.word)) = lower(v_word)
          );
      ELSE
        UPDATE image_uploads iu
        SET missed_words = CASE
              WHEN iu.missed_words IS NOT NULL
                   AND jsonb_typeof(iu.missed_words) = 'array'
                   AND EXISTS (
                     SELECT 1
                     FROM jsonb_array_elements_text(iu.missed_words) AS listed(word)
                     WHERE lower(btrim(listed.word)) = lower(v_word)
                   ) THEN iu.missed_words
              WHEN iu.missed_words IS NOT NULL AND jsonb_typeof(iu.missed_words) = 'array'
                   THEN iu.missed_words || to_jsonb(v_word)
              ELSE jsonb_build_array(v_word)
            END,
            task = regexp_replace(iu.task, '-(unverified|X|x|✓|checkmark|correct|incorrect)$', '-X')
        WHERE iu.profile = v_profile
          AND iu.task ~ ('^' || v_prefix || 'SpellingOCRPaper-' || v_today || '-.+-(X|x|✓|checkmark|correct|incorrect)$')
          AND lower(v_word) IN (
            SELECT lower(btrim(part))
            FROM unnest(string_to_array(
              (regexp_match(iu.task, '^' || v_prefix || 'SpellingOCRPaper-' || v_today || '-(.+)-(?:X|x|✓|checkmark|correct|incorrect)$'))[1],
              '|'
            )) AS part
          );
      END IF;
      GET DIAGNOSTICS v_one = ROW_COUNT;
      v_updated := v_updated + v_one;

      v_words := NULL;
      SELECT COALESCE(words, '[]'::jsonb)
        INTO v_words
      FROM spelling_dictation_reviews
      WHERE profile = v_profile
        AND review_date = v_date
        AND language = v_language;
      IF NOT FOUND THEN
        v_words := NULL;
      END IF;

      IF v_correct THEN
        SELECT COALESCE(jsonb_agg(to_jsonb(btrim(elem.word)) ORDER BY elem.ord), '[]'::jsonb)
          INTO v_stored
        FROM jsonb_array_elements_text(COALESCE(v_words, '[]'::jsonb)) WITH ORDINALITY AS elem(word, ord)
        WHERE btrim(elem.word) <> ''
          AND lower(btrim(elem.word)) <> lower(v_word);
      ELSE
        v_stored := COALESCE(v_words, '[]'::jsonb);
        IF NOT EXISTS (
          SELECT 1
          FROM jsonb_array_elements_text(v_stored) AS listed(word)
          WHERE lower(btrim(listed.word)) = lower(v_word)
        ) THEN
          v_stored := v_stored || to_jsonb(v_word);
        END IF;
      END IF;

      IF v_words IS NOT NULL OR NOT v_correct THEN
        IF EXISTS (
          SELECT 1
          FROM spelling_dictation_reviews
          WHERE profile = v_profile
            AND review_date = v_date
            AND language = v_language
        ) THEN
          UPDATE spelling_dictation_reviews
          SET words = v_stored,
              status = CASE WHEN jsonb_array_length(v_stored) = 0 THEN 'complete' ELSE 'incomplete' END,
              xtra_round = CASE
                WHEN jsonb_array_length(v_stored) > 0 THEN COALESCE(xtra_round, 1)
                ELSE xtra_round
              END
          WHERE profile = v_profile
            AND review_date = v_date
            AND language = v_language
            AND words IS DISTINCT FROM v_stored;
          GET DIAGNOSTICS v_one = ROW_COUNT;
          v_updated := v_updated + v_one;
        ELSIF jsonb_array_length(v_stored) > 0 THEN
          INSERT INTO spelling_dictation_reviews (profile, review_date, language, status, webhook_sent, words, xtra_round)
          VALUES (v_profile, v_date, v_language, 'incomplete', false, v_stored, 1);
          v_updated := v_updated + 1;
        END IF;
      END IF;
      CONTINUE;
    END IF;

    SELECT task, profile
      INTO v_task, v_profile
    FROM image_uploads
    WHERE id = v_id;

    IF v_task IS NULL THEN
      CONTINUE;
    END IF;
    IF v_task !~ '-(unverified|X|x|✓|checkmark|correct|incorrect)$' THEN
      CONTINUE;
    END IF;

    v_was_scored := v_task !~ '-unverified$';
    IF v_was_scored AND v_task NOT LIKE ('%-' || v_today || '-%') THEN
      RAISE EXCEPTION 'Spelling scores can be corrected only for today';
    END IF;

    IF NOT v_correct AND v_missed IS NOT NULL AND jsonb_typeof(v_missed) = 'array' THEN
      v_stored := '[]'::jsonb;
      FOR v_j IN 0 .. jsonb_array_length(v_missed) - 1 LOOP
        v_word := btrim(v_missed ->> v_j);
        IF v_word <> '' AND NOT EXISTS (
          SELECT 1
          FROM jsonb_array_elements_text(v_stored) AS existing(word)
          WHERE lower(existing.word) = lower(v_word)
        ) THEN
          v_stored := v_stored || to_jsonb(v_word);
        END IF;
      END LOOP;
    END IF;

    UPDATE image_uploads
    SET task = regexp_replace(task, '-(unverified|X|x|✓|checkmark|correct|incorrect)$', CASE WHEN v_correct THEN '-✓' ELSE '-X' END),
        missed_words = CASE
          WHEN v_correct THEN NULL
          WHEN v_missed IS NOT NULL AND jsonb_typeof(v_missed) = 'array' THEN v_stored
          ELSE missed_words
        END
    WHERE id = v_id
      AND task ~ '-(unverified|X|x|✓|checkmark|correct|incorrect)$'
      AND (task LIKE '%-unverified' OR task LIKE ('%-' || v_today || '-%'));
    GET DIAGNOSTICS v_one = ROW_COUNT;
    v_updated := v_updated + v_one;
    IF v_one = 0 OR NOT v_was_scored THEN
      CONTINUE;
    END IF;

    v_prefix := CASE WHEN v_task LIKE 'Fr%' THEN 'Fr' ELSE 'Eng' END;
    v_list_photo := v_task ~ ('^' || v_prefix || 'SpellingOCR-')
      OR v_task ~ ('^' || v_prefix || 'SpellingOCRPaper-');
    IF NOT v_list_photo THEN
      CONTINUE;
    END IF;
    IF EXISTS (
      SELECT 1
      FROM spelling_dictation_reviews
      WHERE profile = v_profile
        AND review_date = v_date
        AND language = CASE WHEN v_prefix = 'Fr' THEN 'fr' ELSE 'eng' END
        AND jumble_scored
    ) THEN
      CONTINUE;
    END IF;

    v_language := CASE WHEN v_prefix = 'Fr' THEN 'fr' ELSE 'eng' END;
    v_ocr_re := '^' || v_prefix || 'SpellingOCR-' || v_today || '-[0-9]+-(.+)-(X|x|incorrect)$';
    v_paper_re := '^' || v_prefix || 'SpellingOCRPaper-' || v_today || '-.+-(X|x|incorrect)$';

    SELECT COALESCE(jsonb_agg(to_jsonb(picked.word) ORDER BY picked.ord), '[]'::jsonb)
      INTO v_words
    FROM (
      SELECT DISTINCT ON (lower(btrim(found.word))) btrim(found.word) AS word, found.ord
      FROM (
        SELECT (regexp_match(iu.task, v_ocr_re))[1] AS word,
               COALESCE((regexp_match(iu.task, '^' || v_prefix || 'SpellingOCR-' || v_today || '-([0-9]+)-'))[1], '0')::int AS ord
        FROM image_uploads iu
        WHERE iu.profile = v_profile
          AND iu.task ~ v_ocr_re
        UNION ALL
        SELECT elem.word, (100000 + elem.ord)::int
        FROM image_uploads iu
        CROSS JOIN LATERAL jsonb_array_elements_text(iu.missed_words) WITH ORDINALITY AS elem(word, ord)
        WHERE iu.profile = v_profile
          AND iu.task ~ v_paper_re
          AND iu.missed_words IS NOT NULL
          AND jsonb_typeof(iu.missed_words) = 'array'
      ) found
      WHERE btrim(COALESCE(found.word, '')) <> ''
      ORDER BY lower(btrim(found.word)), found.ord
    ) picked;

    IF EXISTS (
      SELECT 1
      FROM spelling_dictation_reviews
      WHERE profile = v_profile
        AND review_date = v_date
        AND language = v_language
    ) THEN
      UPDATE spelling_dictation_reviews
      SET words = v_words,
          status = CASE WHEN jsonb_array_length(v_words) = 0 THEN 'complete' ELSE 'incomplete' END
      WHERE profile = v_profile
        AND review_date = v_date
        AND language = v_language
        AND NOT jumble_scored;
    ELSIF jsonb_array_length(v_words) > 0 THEN
      INSERT INTO spelling_dictation_reviews (profile, review_date, language, status, webhook_sent, words, xtra_round)
      VALUES (v_profile, v_date, v_language, 'incomplete', false, v_words, 1);
    END IF;
  END LOOP;

  RETURN v_updated;
END;
$$;

GRANT EXECUTE ON FUNCTION af_score_spelling_photos(jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_set_spelling_xtra_words.sql
-- -----------------------------------------------------------------------------
-- Call site: the Grok spelling automation, only when at least one word was incorrect.
-- Do not call this when every photo was correct. An empty list is ignored.
-- The first call publishes round 1. A later call, after that round is fully scored,
-- replaces the list and starts the next round.

ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS jumble_scored BOOLEAN NOT NULL DEFAULT false;

CREATE OR REPLACE FUNCTION af_set_spelling_xtra_words(
  p_profile text,
  p_language text,
  p_date date,
  p_words text[]
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_words jsonb := '[]'::jsonb;
  v_word text;
  v_round int;
  v_prefix text;
  v_day text;
  v_photo_count int := 0;
  v_unverified int := 0;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language = 'eng' THEN
    v_prefix := 'EngSpellingOCRXtra';
  ELSIF v_language = 'fr' THEN
    v_prefix := 'FrSpellingOCRXtra';
  ELSE
    RAISE EXCEPTION 'Invalid language: %', p_language;
  END IF;
  IF p_date IS NULL THEN
    p_date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  END IF;

  -- A finished jumble already recorded the miss list. A late Grok reply must not replace it.
  IF EXISTS (
    SELECT 1
    FROM spelling_dictation_reviews
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND jumble_scored
  ) THEN
    RETURN;
  END IF;

  IF p_words IS NOT NULL THEN
    FOREACH v_word IN ARRAY p_words LOOP
      v_word := btrim(v_word);
      IF v_word <> '' AND NOT v_words @> jsonb_build_array(v_word) THEN
        v_words := v_words || to_jsonb(v_word);
      END IF;
    END LOOP;
  END IF;
  IF jsonb_array_length(v_words) < 1 THEN
    RETURN;
  END IF;

  INSERT INTO spelling_dictation_reviews (profile, review_date, language, status, webhook_sent)
  VALUES (v_profile, p_date, v_language, 'incomplete', false)
  ON CONFLICT (profile, review_date, language) DO NOTHING;

  SELECT xtra_round INTO v_round
  FROM spelling_dictation_reviews
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language;

  v_day := to_char(p_date, 'YYYY-MM-DD');
  IF v_round IS NOT NULL THEN
    SELECT count(*), count(*) FILTER (WHERE task LIKE '%-unverified')
      INTO v_photo_count, v_unverified
    FROM image_uploads
    WHERE profile = v_profile
      AND task LIKE v_prefix || '-' || v_day || '-r' || lpad(v_round::text, 2, '0') || '-%';
    IF v_unverified > 0 THEN
      RETURN;
    END IF;
    IF v_photo_count > 0 THEN
      v_round := v_round + 1;
    END IF;
  END IF;
  v_round := COALESCE(v_round, 1);

  UPDATE spelling_dictation_reviews
  SET words = v_words,
      xtra_round = v_round,
      status = 'incomplete'
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language
    AND status IS DISTINCT FROM 'complete';
END;
$$;

GRANT EXECUTE ON FUNCTION af_set_spelling_xtra_words(text, text, date, text[]) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_score_spelling_jumble.sql
-- -----------------------------------------------------------------------------
-- Call site: web/jumble.html when a spelling jumble used as OCR or extra copy finishes.
-- Misses are known immediately, so this does not wait for Grok.
-- An empty miss list means every word was right on the first try.
-- p_extra false is the main jumble. Each miss is already rewritten correctly
-- three times in that game, so this does not leave a practice list.
-- p_extra true replaces the list with the words still missed on the extra jumble.
-- p_attempts is every try: {"word","typed","correct","practice","copy"}.
-- practice true is a rewrite after a miss. copy is 1, 2, or 3 for a correct rewrite.
-- The keyboard report reads those rows through af_get_spelling_typing.

DROP FUNCTION IF EXISTS af_score_spelling_jumble(text, text, date, text[], boolean);
DROP FUNCTION IF EXISTS af_score_spelling_jumble(text, text, date, text[], boolean, jsonb);

ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS jumble_scored BOOLEAN NOT NULL DEFAULT false;
ALTER TABLE spelling_dictation_reviews ADD COLUMN IF NOT EXISTS jumble_attempts JSONB;

CREATE OR REPLACE FUNCTION af_score_spelling_jumble(
  p_profile text,
  p_language text,
  p_date date,
  p_missed text[],
  p_extra boolean,
  p_attempts jsonb DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_words jsonb := '[]'::jsonb;
  v_word text;
  v_typed text;
  v_item jsonb;
  v_i int;
  v_attempts jsonb := '[]'::jsonb;
  v_existing jsonb := '[]'::jsonb;
  v_kept jsonb := '[]'::jsonb;
  v_stored jsonb := '[]'::jsonb;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language NOT IN ('eng', 'fr') THEN
    RAISE EXCEPTION 'Invalid language: %', p_language;
  END IF;
  IF p_date IS NULL THEN
    p_date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  END IF;

  IF p_missed IS NOT NULL THEN
    FOREACH v_word IN ARRAY p_missed LOOP
      v_word := btrim(v_word);
      IF v_word <> '' AND NOT v_words @> jsonb_build_array(v_word) THEN
        v_words := v_words || to_jsonb(v_word);
      END IF;
    END LOOP;
  END IF;

  IF p_attempts IS NOT NULL AND jsonb_typeof(p_attempts) = 'array' THEN
    FOR v_i IN 0 .. jsonb_array_length(p_attempts) - 1 LOOP
      v_item := p_attempts -> v_i;
      v_word := btrim(COALESCE(v_item->>'word', ''));
      v_typed := btrim(COALESCE(v_item->>'typed', ''));
      IF v_word <> '' THEN
        v_attempts := v_attempts || jsonb_build_array(jsonb_build_object(
          'word', v_word,
          'typed', v_typed,
          'correct', COALESCE((v_item->>'correct')::boolean, false),
          'extra', COALESCE(p_extra, false),
          'practice', COALESCE((v_item->>'practice')::boolean, false),
          'copy', GREATEST(COALESCE((v_item->>'copy')::int, 0), 0)
        ));
      END IF;
    END LOOP;
  END IF;

  INSERT INTO spelling_dictation_reviews (profile, review_date, language, status, webhook_sent)
  VALUES (v_profile, p_date, v_language, 'incomplete', false)
  ON CONFLICT (profile, review_date, language) DO NOTHING;

  SELECT COALESCE(jumble_attempts, '[]'::jsonb)
    INTO v_existing
  FROM spelling_dictation_reviews
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language;

  IF p_attempts IS NULL OR jsonb_typeof(p_attempts) <> 'array' OR jsonb_array_length(p_attempts) = 0 THEN
    v_stored := v_existing;
  ELSIF COALESCE(p_extra, false) THEN
    SELECT COALESCE(jsonb_agg(elem ORDER BY ord), '[]'::jsonb)
      INTO v_kept
    FROM jsonb_array_elements(v_existing) WITH ORDINALITY AS listed(elem, ord)
    WHERE COALESCE((elem->>'extra')::boolean, false) = false;
    v_stored := v_kept || v_attempts;
  ELSE
    v_stored := v_attempts;
  END IF;

  UPDATE spelling_dictation_reviews
  SET jumble_scored = true,
      words = CASE WHEN COALESCE(p_extra, false) THEN v_words ELSE '[]'::jsonb END,
      jumble_attempts = v_stored,
      xtra_round = CASE
        WHEN COALESCE(p_extra, false) AND jsonb_array_length(v_words) > 0 THEN COALESCE(xtra_round, 1)
        ELSE xtra_round
      END,
      status = CASE
        WHEN status = 'complete' AND NOT COALESCE(p_extra, false) THEN status
        WHEN COALESCE(p_extra, false) AND jsonb_array_length(v_words) = 0 THEN status
        ELSE 'incomplete'
      END
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language;
END;
$$;

GRANT EXECUTE ON FUNCTION af_score_spelling_jumble(text, text, date, text[], boolean, jsonb) TO anon, authenticated, service_role;

-- Report call site: reports/spelling_jumble_report.html and reports/spelling_ocr_detail.html.
-- Returns {"eng":[...],"fr":[...]} for a profile and Toronto day.
-- Each item is {"word","typed","correct","extra","practice","copy"}.
-- Older keyboard sessions stored only the missed words, so those come back with an empty typed string.

CREATE OR REPLACE FUNCTION af_get_spelling_typing(
  p_profile text,
  p_date date
)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_result jsonb := '{}'::jsonb;
  v_row record;
  v_attempts jsonb;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF p_date IS NULL THEN
    p_date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  END IF;

  FOR v_row IN
    SELECT language, jumble_attempts, words
    FROM spelling_dictation_reviews
    WHERE profile = v_profile
      AND review_date = p_date
      AND COALESCE(jumble_scored, false)
  LOOP
    v_attempts := NULL;
    IF v_row.jumble_attempts IS NOT NULL
       AND jsonb_typeof(v_row.jumble_attempts) = 'array'
       AND jsonb_array_length(v_row.jumble_attempts) > 0 THEN
      v_attempts := v_row.jumble_attempts;
    ELSIF v_row.words IS NOT NULL
       AND jsonb_typeof(v_row.words) = 'array'
       AND jsonb_array_length(v_row.words) > 0 THEN
      SELECT COALESCE(jsonb_agg(jsonb_build_object(
        'word', item,
        'typed', '',
        'correct', false,
        'extra', false
      )), '[]'::jsonb)
        INTO v_attempts
      FROM jsonb_array_elements_text(v_row.words) AS item;
    END IF;
    IF v_attempts IS NOT NULL THEN
      v_result := v_result || jsonb_build_object(v_row.language, v_attempts);
    END IF;
  END LOOP;

  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION af_get_spelling_typing(text, date) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_enqueue_spelling_jumble_review.sql
-- -----------------------------------------------------------------------------
-- Call site: web/jumble.html after af_score_spelling_jumble completes.
-- Fires once per profile, language, and day when jumble typing is complete.
-- The jumble stores attempts immediately, so jumble_scored is already true.
-- This webhook tells Grok to review the typed attempts and update xtra words if needed.
-- Same webhook endpoint as spelling OCR.

CREATE OR REPLACE FUNCTION af_enqueue_spelling_jumble_review(
  p_profile text,
  p_language text,
  p_date date
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_day text;
  v_token text;
  v_body text;
  v_status int;
  v_claimed int;
  v_jumble_scored boolean;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language NOT IN ('eng', 'fr') THEN
    RAISE EXCEPTION 'Invalid language: %', p_language;
  END IF;
  IF p_date IS NULL THEN
    RETURN;
  END IF;

  v_day := to_char(p_date, 'YYYY-MM-DD');

  -- Only proceed if jumble_scored is true (af_score_spelling_jumble already ran)
  SELECT COALESCE(jumble_scored, false)
    INTO v_jumble_scored
  FROM spelling_dictation_reviews
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language;

  IF NOT COALESCE(v_jumble_scored, false) THEN
    RETURN;
  END IF;

  -- Mark webhook_sent = true to prevent duplicate webhooks
  UPDATE spelling_dictation_reviews
  SET webhook_sent = true
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language
    AND webhook_sent = false
    AND jumble_scored = true
    AND status IS DISTINCT FROM 'complete';

  GET DIAGNOSTICS v_claimed = ROW_COUNT;
  IF v_claimed = 0 THEN
    RETURN;
  END IF;

  SELECT decrypted_secret INTO v_token
  FROM vault.decrypted_secrets
  WHERE name = 'spelling_ocr_webhook_bearer'
  LIMIT 1;

  IF v_token IS NULL OR btrim(v_token) = '' THEN
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling_ocr_webhook_bearer not configured in Supabase Vault';
    RETURN;
  END IF;

  v_body := jsonb_build_object(
    'profile', v_profile,
    'language', v_language,
    'date', v_day,
    'kind', 'jumble'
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
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling jumble webhook request failed: %', SQLERRM;
    RETURN;
  END;

  IF v_status IS NULL OR v_status < 200 OR v_status >= 300 THEN
    UPDATE spelling_dictation_reviews
    SET webhook_sent = false
    WHERE profile = v_profile
      AND review_date = p_date
      AND language = v_language
      AND status IS DISTINCT FROM 'complete';
    RAISE WARNING 'spelling jumble webhook returned status %', COALESCE(v_status, -1);
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_enqueue_spelling_jumble_review(text, text, date) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_enqueue_spelling_xtra_review.sql
-- -----------------------------------------------------------------------------
-- Call site: web/xtra.html after the rewrite sheet is stored, and web/map.html if that webhook never went out.
-- Paper sends one sheet and p_expected_count 1. Screen sends one drawing per copy.
-- Sends kind "xtra".
-- xtra_sent_round stops a second POST for the same round.
-- The next round can send again after af_set_spelling_xtra_words advances xtra_round.

CREATE OR REPLACE FUNCTION af_enqueue_spelling_xtra_review(
  p_profile text,
  p_language text,
  p_date date,
  p_expected_count int
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_prefix text;
  v_day text;
  v_round int;
  v_sent int;
  v_count int;
  v_token text;
  v_body text;
  v_status int;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language = 'eng' THEN
    v_prefix := 'EngSpellingOCRXtra';
  ELSIF v_language = 'fr' THEN
    v_prefix := 'FrSpellingOCRXtra';
  ELSE
    RAISE EXCEPTION 'Invalid language: %', p_language;
  END IF;
  IF p_date IS NULL OR COALESCE(p_expected_count, 0) < 1 THEN
    RETURN;
  END IF;

  SELECT xtra_round, COALESCE(xtra_sent_round, 0)
    INTO v_round, v_sent
  FROM spelling_dictation_reviews
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language;

  IF v_round IS NULL OR v_sent >= v_round THEN
    RETURN;
  END IF;

  v_day := to_char(p_date, 'YYYY-MM-DD');
  SELECT count(*) INTO v_count
  FROM image_uploads
  WHERE profile = v_profile
    AND task LIKE v_prefix || '-' || v_day || '-r' || lpad(v_round::text, 2, '0') || '-%';

  IF v_count < p_expected_count THEN
    RETURN;
  END IF;

  UPDATE spelling_dictation_reviews
  SET xtra_sent_round = v_round
  WHERE profile = v_profile
    AND review_date = p_date
    AND language = v_language
    AND COALESCE(xtra_sent_round, 0) < v_round
    AND status IS DISTINCT FROM 'complete';

  IF NOT FOUND THEN
    RETURN;
  END IF;

  SELECT decrypted_secret INTO v_token
  FROM vault.decrypted_secrets
  WHERE name = 'spelling_ocr_webhook_bearer'
  LIMIT 1;

  IF v_token IS NULL OR btrim(v_token) = '' THEN
    UPDATE spelling_dictation_reviews
    SET xtra_sent_round = v_sent
    WHERE profile = v_profile AND review_date = p_date AND language = v_language;
    RAISE WARNING 'spelling_ocr_webhook_bearer not configured in Supabase Vault';
    RETURN;
  END IF;

  v_body := jsonb_build_object(
    'profile', v_profile,
    'language', v_language,
    'date', v_day,
    'kind', 'xtra',
    'round', v_round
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
    UPDATE spelling_dictation_reviews
    SET xtra_sent_round = v_sent
    WHERE profile = v_profile AND review_date = p_date AND language = v_language;
    RAISE WARNING 'spelling extra webhook request failed: %', SQLERRM;
    RETURN;
  END;

  IF v_status IS NULL OR v_status < 200 OR v_status >= 300 THEN
    UPDATE spelling_dictation_reviews
    SET xtra_sent_round = v_sent
    WHERE profile = v_profile AND review_date = p_date AND language = v_language;
    RAISE WARNING 'spelling extra webhook returned status %', COALESCE(v_status, -1);
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_enqueue_spelling_xtra_review(text, text, date, int) TO authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_mark_spelling_xtra_complete.sql
-- -----------------------------------------------------------------------------
-- Call site: web/map.html when the extra task has nothing left to practice.

CREATE OR REPLACE FUNCTION af_mark_spelling_xtra_complete(
  p_profile text,
  p_language text,
  p_date date
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_language text := lower(trim(p_language));
  v_status jsonb;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_language NOT IN ('eng', 'fr') THEN
    RAISE EXCEPTION 'Invalid language: %', p_language;
  END IF;
  IF p_date IS NULL THEN
    p_date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  END IF;

  v_status := af_get_spelling_xtra_status(v_profile, v_language, p_date);
  IF v_status->>'phase' IS DISTINCT FROM 'perfect' THEN
    RAISE EXCEPTION 'Spelling extra is not finished';
  END IF;

  INSERT INTO spelling_dictation_reviews (profile, review_date, language, status, webhook_sent)
  VALUES (v_profile, p_date, v_language, 'complete', false)
  ON CONFLICT (profile, review_date, language) DO UPDATE
  SET status = 'complete';
END;
$$;

GRANT EXECUTE ON FUNCTION af_mark_spelling_xtra_complete(text, text, date) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_maybe_record_collector_card_day.sql
-- -----------------------------------------------------------------------------
-- Call sites: af_update_task_completion (required), af_update_tasks_checklist_items (mark done).
--
-- When all visible required work for today is done (same definition as
-- af_get_required_progress_today — checklist with stars<=0 excluded), upsert one
-- collector_card_days row for today's Toronto date (earn_source required_done).
-- Idempotent per profile/day/source.

DROP FUNCTION IF EXISTS af_maybe_record_collector_card_day(text);

CREATE OR REPLACE FUNCTION af_maybe_record_collector_card_day(p_profile text)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  progress jsonb;
  all_done boolean;
  today date;
BEGIN
  progress := af_get_required_progress_today(p_profile);
  all_done := COALESCE((progress->>'all_done')::boolean, false);
  IF NOT all_done THEN
    RETURN;
  END IF;

  today := (NOW() AT TIME ZONE 'America/Toronto')::date;

  INSERT INTO collector_card_days (profile, completion_date, earned_at, paid_out, earn_source)
  VALUES (
    p_profile,
    today,
    (NOW() AT TIME ZONE 'America/Toronto'),
    false,
    'required_done'
  )
  ON CONFLICT (profile, completion_date, earn_source) DO NOTHING;
END;
$$;

GRANT EXECUTE ON FUNCTION af_maybe_record_collector_card_day(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_payout_collector_cards.sql
-- -----------------------------------------------------------------------------
-- Call sites (parent HTML reports):
--   reports/collector_cards.html — mark N oldest unpaid collector-card days as paid out.
--
-- Marks the oldest unpaid collector_card_days rows for p_profile (by completion_date).
-- Returns jsonb: { profile, requested, paid_out_count, remaining_unpaid }.

DROP FUNCTION IF EXISTS af_payout_collector_cards(text, int);

CREATE OR REPLACE FUNCTION af_payout_collector_cards(
  p_profile text,
  p_count int
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_count int := GREATEST(COALESCE(p_count, 0), 0);
  v_paid int := 0;
  v_remaining int := 0;
  v_now timestamp(3) := (NOW() AT TIME ZONE 'America/Toronto');
BEGIN
  IF v_count > 0 THEN
    WITH to_pay AS (
      SELECT id
      FROM collector_card_days
      WHERE profile = p_profile
        AND paid_out = false
      ORDER BY completion_date ASC, id ASC
      LIMIT v_count
    ),
    updated AS (
      UPDATE collector_card_days c
      SET
        paid_out = true,
        paid_out_at = v_now
      FROM to_pay t
      WHERE c.id = t.id
      RETURNING c.id
    )
    SELECT COUNT(*) INTO v_paid FROM updated;
  END IF;

  SELECT COUNT(*) INTO v_remaining
  FROM collector_card_days
  WHERE profile = p_profile
    AND paid_out = false;

  RETURN jsonb_build_object(
    'profile', p_profile,
    'requested', v_count,
    'paid_out_count', v_paid,
    'remaining_unpaid', v_remaining
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_payout_collector_cards(text, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_or_unlock_daily_prize.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfGetOrUnlockDailyPrize.
--   app/src/main/java/com/talq2me/baerened/RewardSpinnerActivity.kt  -  resolve/open daily prize.

-- If prize_unlocked already exists for the profile, return it.
-- Otherwise, unlock only when all visible required/checklist tasks are complete for today.
-- Newly unlocking Pokemon/Soccer Card also records one collector_card_days row (spin_prize).
-- Newly unlocking Extra 10 minutes screen time also grants 10 banked/active reward minutes (once per spin).
DROP FUNCTION IF EXISTS af_get_or_unlock_daily_prize(text);

CREATE OR REPLACE FUNCTION af_get_or_unlock_daily_prize(p_profile text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_prize_unlocked text := NULL;
  v_reward_name text := NULL;
  v_total_tasks int := 0;
  v_incomplete_tasks int := 0;
  v_today text := NULL;
BEGIN
  SELECT
    NULLIF(trim(ud.prize_unlocked), '')
  INTO v_prize_unlocked
  FROM user_data ud
  WHERE ud.profile = p_profile
  FOR UPDATE;

  IF NOT FOUND THEN
    RETURN jsonb_build_object(
      'prize_unlocked', NULL,
      'newly_unlocked', false,
      'eligible', false
    );
  END IF;

  -- Reset first so a stale last_reset cannot wipe prize_unlocked when Extra 10 minutes
  -- calls af_reward_time_add (that RPC now runs af_daily_reset before granting minutes).
  PERFORM af_daily_reset(p_profile);

  SELECT
    NULLIF(trim(ud.prize_unlocked), '')
  INTO v_prize_unlocked
  FROM user_data ud
  WHERE ud.profile = p_profile;

  IF v_prize_unlocked IS NOT NULL THEN
    RETURN jsonb_build_object(
      'prize_unlocked', v_prize_unlocked,
      'newly_unlocked', false,
      'eligible', true
    );
  END IF;

  -- Same required games the web battle hub uses to enable Daily Spin.
  -- Checklist items and not-yet-converted tasks do not block the wheel.
  v_today := (ARRAY['sun','mon','tue','wed','thu','fri','sat'])[
    extract(dow FROM (NOW() AT TIME ZONE 'America/Toronto'))::int + 1
  ];

  SELECT
    COUNT(*),
    COUNT(*) FILTER (WHERE NOT done)
  INTO v_total_tasks, v_incomplete_tasks
  FROM (
    SELECT EXISTS (
      SELECT 1
      FROM af_get_tasks_required(p_profile) t
      WHERE NOT COALESCE(t.is_checklist, false)
        AND t.task_name = a.title
        AND lower(coalesce(t.completion_status, '')) IN ('complete', 'done')
    ) AS done
    FROM web_assignments a
    WHERE upper(a.profile) = upper(trim(p_profile))
      AND a.enabled
      AND a.section = 'required'
      AND NOT COALESCE(a.chrome_page, false)
      AND (a.video_sequence IS NULL OR btrim(a.video_sequence) = '')
      AND COALESCE(a.launch, '') NOT IN ('boukili', 'googleReadAlong', 'printing', 'tappableText', 'storyRead')
      AND (
        a.display_days IS NULL
        OR btrim(a.display_days) = ''
        OR position(v_today IN lower(a.display_days)) > 0
      )
  ) web_tasks;

  IF v_total_tasks = 0 THEN
    SELECT
      COUNT(*),
      COUNT(*) FILTER (WHERE lower(coalesce(t.completion_status, 'incomplete')) NOT IN ('complete', 'done'))
    INTO v_total_tasks, v_incomplete_tasks
    FROM af_get_current_required_tasks(p_profile) t;
  END IF;

  IF v_total_tasks = 0 OR v_incomplete_tasks > 0 THEN
    RETURN jsonb_build_object(
      'prize_unlocked', NULL,
      'newly_unlocked', false,
      'eligible', false
    );
  END IF;

  WITH weighted AS (
    SELECT
      rs.id,
      rs.name,
      rs.percent,
      SUM(rs.percent) OVER (ORDER BY rs.id) AS cumulative_weight
    FROM reward_spinner rs
    WHERE rs.percent > 0
  ),
  total AS (
    SELECT MAX(cumulative_weight) AS total_weight
    FROM weighted
  ),
  roll AS (
    SELECT (FLOOR(random() * total_weight) + 1)::int AS ticket
    FROM total
  )
  SELECT w.name
  INTO v_reward_name
  FROM weighted w, roll r
  WHERE w.cumulative_weight >= r.ticket
  ORDER BY w.cumulative_weight
  LIMIT 1;

  IF v_reward_name IS NULL THEN
    RETURN jsonb_build_object(
      'prize_unlocked', NULL,
      'newly_unlocked', false,
      'eligible', false,
      'error', 'No reward spinner rows with positive percent.'
    );
  END IF;

  UPDATE user_data
  SET
    prize_unlocked = v_reward_name,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;

  IF v_reward_name ~* '(pokemon|poke|soccer).{0,20}card' THEN
    INSERT INTO collector_card_days (profile, completion_date, earned_at, paid_out, earn_source)
    VALUES (
      p_profile,
      (NOW() AT TIME ZONE 'America/Toronto')::date,
      (NOW() AT TIME ZONE 'America/Toronto'),
      false,
      'spin_prize'
    )
    ON CONFLICT (profile, completion_date, earn_source) DO NOTHING;
  END IF;

  IF v_reward_name ~* 'extra\s+10\s+minute' THEN
    PERFORM af_reward_time_add(p_profile, 10);
  END IF;

  RETURN jsonb_build_object(
    'prize_unlocked', v_reward_name,
    'newly_unlocked', true,
    'eligible', true
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_get_or_unlock_daily_prize(text) TO anon, authenticated, service_role;

-- The wheel reads this instead of the table, so a locked-down reward_spinner still draws.
CREATE OR REPLACE FUNCTION af_list_reward_spinner()
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT COALESCE(
    jsonb_agg(
      jsonb_build_object('id', rs.id, 'name', rs.name, 'percent', rs.percent)
      ORDER BY rs.id
    ),
    '[]'::jsonb
  )
  FROM reward_spinner rs
  WHERE rs.percent > 0;
$$;

GRANT EXECUTE ON FUNCTION af_list_reward_spinner() TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_task_completion.sql
-- -----------------------------------------------------------------------------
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


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_checklist_items.sql
-- -----------------------------------------------------------------------------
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


-- -----------------------------------------------------------------------------
-- FILE: af_parent_override_edu_site_goal.sql
-- -----------------------------------------------------------------------------
-- Parent Task Manager: force-verify an edu-site task for today and mark it complete/done.

CREATE OR REPLACE FUNCTION af_parent_override_edu_site_goal(
  p_profile text,
  p_task_title text,
  p_is_checklist boolean DEFAULT false
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(btrim(COALESCE(p_profile, '')));
  v_title text := btrim(COALESCE(p_task_title, ''));
  v_date date := (NOW() AT TIME ZONE 'America/Toronto')::date;
  v_now timestamp(3) := (NOW() AT TIME ZONE 'America/Toronto');
  v_kind text;
  v_section text;
  v_params jsonb;
  v_resolved jsonb;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_title = '' THEN
    RAISE EXCEPTION 'p_task_title is required';
  END IF;

  v_section := CASE WHEN COALESCE(p_is_checklist, false) THEN 'checklist' ELSE 'required' END;

  SELECT lower(btrim(COALESCE(wa.verify_kind, ''))), COALESCE(wa.verify_params, '{}'::jsonb)
    INTO v_kind, v_params
  FROM web_assignments wa
  WHERE wa.profile = v_profile
    AND wa.title = v_title
    AND wa.section = v_section
    AND wa.enabled
  LIMIT 1;

  IF v_kind IS NULL OR v_kind = '' THEN
    -- Fall back: any section with this title + verify_kind
    SELECT lower(btrim(COALESCE(wa.verify_kind, ''))), COALESCE(wa.verify_params, '{}'::jsonb), wa.section
      INTO v_kind, v_params, v_section
    FROM web_assignments wa
    WHERE wa.profile = v_profile
      AND wa.title = v_title
      AND wa.enabled
      AND btrim(COALESCE(wa.verify_kind, '')) <> ''
    LIMIT 1;
  END IF;

  IF v_kind IS NULL OR v_kind = '' THEN
    RAISE EXCEPTION 'No verify_kind assignment for task: %', v_title;
  END IF;

  v_resolved := af_edu_site_resolve_goal_params(v_kind, v_params);

  INSERT INTO edu_site_daily_goals AS g (
    profile, goal_date, site_kind, task_title, section,
    target, metric, value_mode, measured_value, baseline_value,
    goal_met, parent_override, note, evaluated_at
  ) VALUES (
    v_profile, v_date, v_kind, v_title, v_section,
    CASE WHEN (v_resolved->>'target') ~ '^-?[0-9]+(\.[0-9]+)?$' THEN (v_resolved->>'target')::numeric ELSE NULL END,
    v_resolved->>'metric',
    COALESCE(v_resolved->>'value_mode', 'cumulative'),
    NULL, NULL,
    true, true, 'parent override', v_now
  )
  ON CONFLICT (profile, goal_date, task_title) DO UPDATE SET
    site_kind = EXCLUDED.site_kind,
    section = EXCLUDED.section,
    goal_met = true,
    parent_override = true,
    note = 'parent override',
    evaluated_at = EXCLUDED.evaluated_at;

  IF v_section = 'checklist' THEN
    PERFORM af_update_tasks_checklist_items(v_profile, v_title, true);
  ELSE
    PERFORM af_update_task_completion(v_profile, v_title, 'required', NULL, NULL, NULL, NULL);
  END IF;

  -- Ensure verification_status is verified even if complete path wrote first
  IF v_section = 'checklist' THEN
    UPDATE user_data
    SET checklist_items = jsonb_set(
          COALESCE(checklist_items, '{}'::jsonb),
          ARRAY[v_title],
          COALESCE(checklist_items->v_title, '{}'::jsonb) || jsonb_build_object(
            'verification_status', 'verified',
            'verification_note', 'parent override',
            'verified_at', v_now,
            'done', true
          ),
          true
        ),
        last_updated = v_now
    WHERE profile = v_profile;
  ELSE
    UPDATE user_data
    SET required_tasks = jsonb_set(
          COALESCE(required_tasks, '{}'::jsonb),
          ARRAY[v_title],
          COALESCE(required_tasks->v_title, '{}'::jsonb) || jsonb_build_object(
            'verification_status', 'verified',
            'verification_note', 'parent override',
            'verified_at', v_now,
            'status', 'complete'
          ),
          true
        ),
        last_updated = v_now
    WHERE profile = v_profile;
  END IF;

  PERFORM af_maybe_complete_edu_site_checker_run(v_profile);

  RETURN jsonb_build_object(
    'profile', v_profile,
    'task_title', v_title,
    'section', v_section,
    'site_kind', v_kind,
    'date', to_char(v_date, 'YYYY-MM-DD'),
    'goal_met', true,
    'parent_override', true
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_parent_override_edu_site_goal(text, text, boolean)
  TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_chores.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeAfUpdateChore; DailyProgressManager (SingleItemUpdate.Chore).

-- BaerenEd: Update a single chore by chore_id. Sets done for that chore in the chores JSONB array.
-- When p_done is true and chore was not done, adds chore's coins_reward (from DB) to coins_earned.
-- Call: POST /rest/v1/rpc/af_update_tasks_chores with body e.g.
--   {"p_profile": "TE", "p_chore_id": 1, "p_done": true}

CREATE OR REPLACE FUNCTION af_update_tasks_chores(
  p_profile text,
  p_chore_id int,
  p_done boolean
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  cur jsonb;
  new_chores jsonb;
  old_done boolean;
  chore_coins int;
  add_coins int := 0;
BEGIN
  SELECT COALESCE(chores, '[]'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;

  SELECT (e->>'done')::boolean, COALESCE((e->>'coins_reward')::int, 0)
    INTO old_done, chore_coins
  FROM jsonb_array_elements(cur) e
  WHERE (e->>'chore_id')::int = p_chore_id
  LIMIT 1;
  old_done := COALESCE(old_done, false);

  IF p_done AND NOT old_done AND chore_coins > 0 THEN
    add_coins := chore_coins;
  END IF;

  new_chores := (
    SELECT jsonb_agg(
      CASE WHEN (elem->>'chore_id')::int = p_chore_id THEN
        elem || jsonb_build_object('done', p_done)
      ELSE
        elem
      END
      ORDER BY ord
    )
    FROM jsonb_array_elements(cur) WITH ORDINALITY AS t(elem, ord)
  );

  UPDATE user_data
  SET
    chores = COALESCE(new_chores, '[]'::jsonb),
    coins_earned = COALESCE(coins_earned, 0) + add_coins,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_chores(text, int, boolean) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_tasks_photo_chores.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   app/src/main/java/com/talq2me/baerened/SupabaseInterface.kt  -  invokeAfUpdatePhotoChore.
--   app/src/main/java/com/talq2me/baerened/ChorePhotoActivity.kt  -  after image upload.

-- BaerenEd: Mark a photo chore complete by chore id. Does not grant berries, minutes, coins, or cash.
-- POST /rest/v1/rpc/af_update_tasks_photo_chores {"p_profile":"AM","p_chore_id":"unload_dishwasher"}

CREATE OR REPLACE FUNCTION af_update_tasks_photo_chores(
  p_profile text,
  p_chore_id text
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  cur jsonb;
  existing jsonb;
BEGIN
  IF NULLIF(TRIM(COALESCE(p_chore_id, '')), '') IS NULL THEN
    RAISE EXCEPTION 'af_update_tasks_photo_chores: p_chore_id is required';
  END IF;

  SELECT COALESCE(photo_chores, '{}'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;
  existing := cur->p_chore_id;
  IF existing IS NULL OR existing = 'null'::jsonb THEN
    RAISE EXCEPTION 'af_update_tasks_photo_chores: unknown chore_id % for profile %', p_chore_id, p_profile;
  END IF;

  UPDATE user_data
  SET
    photo_chores = jsonb_set(cur, ARRAY[p_chore_id], existing || jsonb_build_object('status', 'complete'), true),
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_tasks_photo_chores(text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_game_index.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeAfUpdateGameIndex; DailyProgressManager (SingleItemUpdate.GameIndex).

-- BaerenEd: Update a single key in game_indices for a profile (scalar params only).
-- If the game key is not yet in the JSON, it is added (new games get an entry on first play).
-- Call: POST /rest/v1/rpc/af_update_game_index with body {"p_profile": "TE", "p_game_key": "spellingRace", "p_index": 2}

CREATE OR REPLACE FUNCTION af_update_game_index(
  p_profile text,
  p_game_key text,
  p_index int
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  cur jsonb;
BEGIN
  SELECT COALESCE(game_indices, '{}'::jsonb) INTO cur FROM user_data WHERE profile = p_profile;
  UPDATE user_data
  SET
    game_indices = jsonb_set(COALESCE(cur, '{}'::jsonb), ARRAY[p_game_key], to_jsonb(p_index)::jsonb, true),
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_game_index(text, text, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_pokemon_unlocked.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeAfUpdatePokemonUnlocked; DailyProgressManager (SingleItemUpdate.PokemonUnlocked).

-- BaerenEd: Update pokemon_unlocked for a profile (scalar param only).
-- Call: POST /rest/v1/rpc/af_update_pokemon_unlocked with body {"p_profile": "TE", "p_pokemon_unlocked": 3}

CREATE OR REPLACE FUNCTION af_update_pokemon_unlocked(
  p_profile text,
  p_pokemon_unlocked int
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  UPDATE user_data
  SET
    pokemon_unlocked = p_pokemon_unlocked,
    last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_pokemon_unlocked(text, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_berries_banked.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeAfUpdateBerriesBanked; BattleHubActivity (post-battle berry sync).

-- BaerenEd: Update berries_earned and optionally banked_mins for a profile (scalar params only).
-- Call when berries/banked change without a task completion (e.g. battle spend, reset).
--
-- p_banked_mins: if NULL, banked_mins column is NOT updated (only berries_earned + last_updated).
-- If provided, sets banked_mins to that value (same as before).
--
-- Examples:
--   Battle spend (clear berries only): {"p_profile": "AM", "p_berries_earned": 0, "p_banked_mins": null}
--   Set both: {"p_profile": "TE", "p_berries_earned": 10, "p_banked_mins": 5}

CREATE OR REPLACE FUNCTION af_update_berries_banked(
  p_profile text,
  p_berries_earned int,
  p_banked_mins int DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF p_banked_mins IS NULL THEN
    UPDATE user_data
    SET
      berries_earned = p_berries_earned,
      last_updated = (NOW() AT TIME ZONE 'America/Toronto')
    WHERE profile = p_profile;
  ELSE
    UPDATE user_data
    SET
      berries_earned = p_berries_earned,
      banked_mins = p_banked_mins,
      last_updated = (NOW() AT TIME ZONE 'America/Toronto')
    WHERE profile = p_profile;
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_berries_banked(text, int, int) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_reward_time_use.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeUseRewardTime ("af_reward_time_use"); RewardSelectionActivity.

-- Activates banked reward time: moves banked_mins into reward_time_expiry (Toronto wall clock).

DROP FUNCTION IF EXISTS af_reward_time_use(TEXT);

CREATE OR REPLACE FUNCTION af_reward_time_use(p_profile TEXT)
RETURNS jsonb
LANGUAGE plpgsql
AS $$
DECLARE
    v_banked INTEGER;
    v_expiry TIMESTAMP(3);
    v_now_ts TIMESTAMP(3);
BEGIN
    SELECT COALESCE(banked_mins, 0) INTO v_banked
    FROM user_data
    WHERE profile = p_profile
    FOR UPDATE;

    IF v_banked <= 0 THEN
        RETURN jsonb_build_object('banked_used', 0, 'reward_time_expiry', NULL, 'toronto_now', NULL);
    END IF;

    v_now_ts := (CURRENT_TIMESTAMP AT TIME ZONE 'America/Toronto')::timestamp(3);
    -- Instant + banked minutes, then render as America/Toronto wall clock (matches column contract).
    v_expiry := (
        (CURRENT_TIMESTAMP + (v_banked * INTERVAL '1 minute'))
        AT TIME ZONE 'America/Toronto'
    )::timestamp(3);

    INSERT INTO reward_time_log (profile, event, reward_mins_remaining, logged_at)
    VALUES (
        p_profile,
        'Start Reward Time Session',
        v_banked,
        v_now_ts
    );

    UPDATE user_data
    SET reward_time_expiry = v_expiry,
        banked_mins = 0,
        last_updated = v_now_ts
    WHERE profile = p_profile;

    RETURN jsonb_build_object(
        'banked_used', v_banked,
        'reward_time_expiry', to_char(v_expiry, 'YYYY-MM-DD HH24:MI:SS.MS'),
        'toronto_now', to_char(v_now_ts, 'YYYY-MM-DD HH24:MI:SS.MS')
    );
END;
$$;

GRANT EXECUTE ON FUNCTION af_reward_time_use(TEXT) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_reward_time_pause.sql
-- -----------------------------------------------------------------------------
-- Call sites: BaerenLock SupabaseInterface.pauseRewardTime -> af_reward_time_pause.
-- Other: 000Requirements.md (reward pause behaviour).

-- Pauses active reward time: remaining minutes go to banked_mins; clears reward_time_expiry.

CREATE OR REPLACE FUNCTION af_reward_time_pause(p_profile TEXT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    v_expiry TIMESTAMP(3);
    v_remaining INTEGER;
    v_session_start INTEGER;
    v_now_ts TIMESTAMP(3);
BEGIN
    SELECT reward_time_expiry INTO v_expiry
    FROM user_data
    WHERE profile = p_profile
    FOR UPDATE;

    IF v_expiry IS NULL THEN
        RETURN;
    END IF;

    v_now_ts := (CURRENT_TIMESTAMP AT TIME ZONE 'America/Toronto')::timestamp(3);

    -- True remaining minutes: interpret stored expiry as Toronto wall clock vs current instant.
    v_remaining := GREATEST(0, CEIL(
        EXTRACT(EPOCH FROM (
            (v_expiry AT TIME ZONE 'America/Toronto') - CURRENT_TIMESTAMP
        )) / 60.0
    ));

    -- Never bank more than this session was started with (guards corrupt / mis-parsed expiry values).
    SELECT reward_mins_remaining INTO v_session_start
    FROM reward_time_log
    WHERE profile = p_profile
      AND event = 'Start Reward Time Session'
    ORDER BY logged_at DESC
    LIMIT 1;

    IF v_session_start IS NOT NULL THEN
        v_remaining := LEAST(v_remaining, v_session_start);
    END IF;

    INSERT INTO reward_time_log (profile, event, reward_mins_remaining, logged_at)
    VALUES (
        p_profile,
        'Pause Reward Session',
        v_remaining,
        v_now_ts
    );

    UPDATE user_data
    SET banked_mins = v_remaining,
        reward_time_expiry = NULL,
        last_updated = v_now_ts
    WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_reward_time_pause(TEXT) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_reward_time_expire.sql
-- -----------------------------------------------------------------------------
-- Call sites: BaerenLock SupabaseInterface.expireRewards -> af_reward_time_expire (p_force default false).
-- reports/banked_time.html parent "Expire Reward Time" -> af_reward_time_expire with p_force true.

-- Natural expiry (BaerenLock timer): clears reward_time_expiry only when expiry <= now (Toronto).
-- Parent force expiry (p_force true): ends any active session immediately (expiry set to now, then cleared).

CREATE OR REPLACE FUNCTION af_reward_time_expire(p_profile TEXT, p_force BOOLEAN DEFAULT FALSE)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    v_expiry TIMESTAMP(3);
    v_remaining INTEGER := 0;
    v_updated INTEGER := 0;
    v_now TIMESTAMP(3) := (CURRENT_TIMESTAMP AT TIME ZONE 'America/Toronto')::timestamp(3);
BEGIN
    SELECT reward_time_expiry INTO v_expiry
    FROM user_data
    WHERE profile = p_profile
    FOR UPDATE;

    IF v_expiry IS NULL THEN
        RETURN;
    END IF;

    IF p_force THEN
        IF (v_expiry AT TIME ZONE 'America/Toronto') > CURRENT_TIMESTAMP THEN
            v_remaining := GREATEST(0, CEIL(
                EXTRACT(EPOCH FROM (
                    (v_expiry AT TIME ZONE 'America/Toronto') - CURRENT_TIMESTAMP
                )) / 60.0
            ));
        END IF;

        UPDATE user_data
        SET reward_time_expiry = NULL,
            last_updated = v_now
        WHERE profile = p_profile
          AND reward_time_expiry IS NOT NULL;

        GET DIAGNOSTICS v_updated = ROW_COUNT;

        IF v_updated > 0 THEN
            INSERT INTO reward_time_log (profile, event, reward_mins_remaining, logged_at)
            VALUES (
                p_profile,
                'Parent Ended Reward Session',
                v_remaining,
                v_now
            );
        END IF;
        RETURN;
    END IF;

    -- Natural expiry: session ended when stored Toronto wall-clock expiry is at or before now.
    UPDATE user_data
    SET reward_time_expiry = NULL,
        last_updated = v_now
    WHERE profile = p_profile
      AND reward_time_expiry IS NOT NULL
      AND (reward_time_expiry AT TIME ZONE 'America/Toronto') <= CURRENT_TIMESTAMP;

    GET DIAGNOSTICS v_updated = ROW_COUNT;

    IF v_updated > 0 THEN
        INSERT INTO reward_time_log (profile, event, reward_mins_remaining, logged_at)
        VALUES (
            p_profile,
            'Reward Session Expiry',
            0,
            v_now
        );
    END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_reward_time_expire(TEXT, BOOLEAN) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_reward_time_add.sql
-- -----------------------------------------------------------------------------
-- Call sites (BaerenEd Android, this repo):
--   SupabaseInterface.invokeAddRewardTime; MainActivity.kt (grant minutes); BattleHubActivity.kt.
-- reports/banked_time.html — positive minutes add, negative minutes remove.

-- Parent path: add/remove minutes on banked_mins (no active session) or extend/shrink active reward_time_expiry.
-- Runs af_daily_reset first so a later BaerenLock refresh cannot wipe minutes that were added
-- before today's reset (last_reset still yesterday). After reset, last_reset is today and the
-- added minutes survive the tablet refresh.

CREATE OR REPLACE FUNCTION af_reward_time_add(p_profile TEXT, p_minutes INTEGER)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    v_now TIMESTAMP(3) := (NOW() AT TIME ZONE 'America/Toronto');
    v_sub INTEGER;
BEGIN
    IF p_minutes IS NULL OR p_minutes = 0 THEN
        RETURN;
    END IF;

    -- BaerenLock downloadUserDataFromCloud() calls af_daily_reset before reading banked_mins.
    -- If the parent adds time while last_reset is still yesterday, that refresh zeros the grant.
    PERFORM af_daily_reset(p_profile);
    v_now := (NOW() AT TIME ZONE 'America/Toronto');

    IF p_minutes > 0 THEN
        UPDATE user_data
        SET reward_time_expiry = CASE
                WHEN reward_time_expiry IS NOT NULL AND reward_time_expiry > v_now
                    THEN reward_time_expiry + (p_minutes * INTERVAL '1 minute')
                ELSE reward_time_expiry
            END,
            banked_mins = CASE
                WHEN reward_time_expiry IS NULL OR reward_time_expiry <= v_now
                    THEN COALESCE(banked_mins, 0) + p_minutes
                ELSE banked_mins
            END,
            last_updated = v_now
        WHERE profile = p_profile;
        RETURN;
    END IF;

    v_sub := -p_minutes;

    UPDATE user_data
    SET reward_time_expiry = CASE
            WHEN reward_time_expiry IS NOT NULL AND reward_time_expiry > v_now THEN
                CASE
                    WHEN reward_time_expiry - (v_sub * INTERVAL '1 minute') <= v_now THEN NULL
                    ELSE reward_time_expiry - (v_sub * INTERVAL '1 minute')
                END
            ELSE reward_time_expiry
        END,
        banked_mins = CASE
            WHEN reward_time_expiry IS NULL OR reward_time_expiry <= v_now
                THEN GREATEST(0, COALESCE(banked_mins, 0) - v_sub)
            ELSE banked_mins
        END,
        last_updated = v_now
    WHERE profile = p_profile;
END;
$$;

GRANT EXECUTE ON FUNCTION af_reward_time_add(TEXT, INTEGER) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_push_profile_config_to_github.sql
-- -----------------------------------------------------------------------------
-- Parent schedule editor: push profile config JSON (and optional schedule master) to GitHub (Contents API).
-- Call site: reports/schedule_editor.html (after user_data PATCH).
--
-- Setup (Supabase Dashboard → Project Settings → Vault):
--   1. schedule_editor_write_key  — shared secret; enter same value in reports config.
--   2. github_config_pat          — fine-grained PAT with Contents: Read and write on BaerenEd-Android-App.
--
-- GitHub branch: V3 (same branch GitHub Pages serves for config).

DROP FUNCTION IF EXISTS af_push_profile_config_to_github(text, jsonb, text);
DROP FUNCTION IF EXISTS af_push_profile_config_to_github(text, jsonb, text, jsonb);

CREATE OR REPLACE FUNCTION af_push_profile_config_to_github(
  p_profile text,
  p_config_json jsonb,
  p_write_key text,
  p_schedule_master_json jsonb DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_expected_key text;
  v_pat text;
  v_files jsonb;
  v_file jsonb;
  v_idx int;
  v_file_count int;
  v_path text;
  v_api_url text;
  v_get_status int;
  v_get_body jsonb;
  v_sha text;
  v_content text;
  v_content_b64 text;
  v_put_request text;
  v_put_status int;
  v_put_response jsonb;
  v_paths jsonb := '[]'::jsonb;
  v_branch text := 'V3';
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  IF p_config_json IS NULL OR jsonb_typeof(p_config_json) != 'object' THEN
    RAISE EXCEPTION 'p_config_json must be a JSON object';
  END IF;

  SELECT decrypted_secret INTO v_expected_key
  FROM vault.decrypted_secrets
  WHERE name = 'schedule_editor_write_key'
  LIMIT 1;

  IF v_expected_key IS NULL OR v_expected_key = '' THEN
    RAISE EXCEPTION 'schedule_editor_write_key not configured in Supabase Vault';
  END IF;

  IF p_write_key IS NULL OR p_write_key = '' OR p_write_key IS DISTINCT FROM v_expected_key THEN
    RAISE EXCEPTION 'Invalid schedule editor write key';
  END IF;

  SELECT decrypted_secret INTO v_pat
  FROM vault.decrypted_secrets
  WHERE name = 'github_config_pat'
  LIMIT 1;

  IF v_pat IS NULL OR v_pat = '' THEN
    RAISE EXCEPTION 'github_config_pat not configured in Supabase Vault';
  END IF;

  v_files := jsonb_build_array(
    jsonb_build_object(
      'path', 'app/src/main/assets/config/' || v_profile || '_config.json',
      'payload', p_config_json,
      'message', 'Schedule editor: update ' || v_profile || '_config.json'
    )
  );

  IF p_schedule_master_json IS NOT NULL AND jsonb_typeof(p_schedule_master_json) = 'object' THEN
    v_files := v_files || jsonb_build_array(
      jsonb_build_object(
        'path', 'app/src/main/assets/config/schedule_master_' || v_profile || '.json',
        'payload', p_schedule_master_json,
        'message', 'Schedule editor: update schedule_master_' || v_profile || '.json'
      )
    );
  END IF;

  v_file_count := jsonb_array_length(v_files);
  FOR v_idx IN 0 .. v_file_count - 1 LOOP
    v_file := v_files -> v_idx;
    v_path := v_file->>'path';
    v_api_url := 'https://api.github.com/repos/talq2me/BaerenEd-Android-App/contents/' || v_path || '?ref=' || v_branch;

    SELECT r.status, r.content::jsonb
    INTO v_get_status, v_get_body
    FROM extensions.http((
      'GET',
      v_api_url,
      ARRAY[
        extensions.http_header('Authorization', 'Bearer ' || v_pat),
        extensions.http_header('Accept', 'application/vnd.github+json'),
        extensions.http_header('User-Agent', 'BaerenEd-Schedule-Editor')
      ]::extensions.http_header[],
      NULL,
      NULL
    )::extensions.http_request) r;

    IF v_get_status != 200 OR v_get_body IS NULL THEN
      RAISE EXCEPTION 'GitHub GET failed for % (status %): %', v_path, COALESCE(v_get_status, -1), COALESCE(v_get_body::text, 'null');
    END IF;

    v_sha := v_get_body->>'sha';
    IF v_sha IS NULL OR v_sha = '' THEN
      RAISE EXCEPTION 'GitHub GET did not return file sha for %', v_path;
    END IF;

    v_content := jsonb_pretty(v_file->'payload');
    v_content_b64 := encode(convert_to(v_content, 'UTF8'), 'base64');

    v_put_request := jsonb_build_object(
      'message', v_file->>'message',
      'content', v_content_b64,
      'branch', v_branch,
      'sha', v_sha
    )::text;

    SELECT r.status, r.content::jsonb
    INTO v_put_status, v_put_response
    FROM extensions.http((
      'PUT',
      'https://api.github.com/repos/talq2me/BaerenEd-Android-App/contents/' || v_path,
      ARRAY[
        extensions.http_header('Authorization', 'Bearer ' || v_pat),
        extensions.http_header('Accept', 'application/vnd.github+json'),
        extensions.http_header('User-Agent', 'BaerenEd-Schedule-Editor')
      ]::extensions.http_header[],
      'application/json',
      v_put_request
    )::extensions.http_request) r;

    IF v_put_status NOT IN (200, 201) THEN
      RAISE EXCEPTION 'GitHub PUT failed for % (status %): %', v_path, COALESCE(v_put_status, -1), COALESCE(v_put_response::text, 'null');
    END IF;

    v_paths := v_paths || jsonb_build_array(v_path);
  END LOOP;

  RETURN jsonb_build_object(
    'ok', true,
    'profile', v_profile,
    'path', v_paths->>0,
    'paths', v_paths,
    'master_path', CASE WHEN jsonb_array_length(v_paths) > 1 THEN v_paths->>1 ELSE NULL END,
    'branch', v_branch,
    'commit_sha', v_put_response->'commit'->>'sha'
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_push_profile_config_to_github(text, jsonb, text, jsonb) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_log_behavior.sql
-- -----------------------------------------------------------------------------
-- Call sites (reports):
--   reports/behavior_log.html — parent taps a behavior button to insert a log row.

-- Inserts one behavior_log row with America/Toronto wall-clock log_date_time.
-- Returns the inserted row so the UI can refresh immediately if desired.

CREATE OR REPLACE FUNCTION af_log_behavior(
    p_profile text,
    p_behavior text,
    p_category text
)
RETURNS TABLE (
    id bigint,
    profile text,
    behavior text,
    category text,
    log_date_time timestamp
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    IF p_profile IS NULL OR btrim(p_profile) = '' THEN
        RAISE EXCEPTION 'p_profile is required';
    END IF;
    IF p_behavior IS NULL OR btrim(p_behavior) = '' THEN
        RAISE EXCEPTION 'p_behavior is required';
    END IF;
    IF p_category IS NULL OR btrim(p_category) = '' THEN
        RAISE EXCEPTION 'p_category is required';
    END IF;

    RETURN QUERY
    INSERT INTO behavior_log (profile, behavior, category, log_date_time)
    VALUES (
        btrim(p_profile),
        btrim(p_behavior),
        btrim(p_category),
        (NOW() AT TIME ZONE 'America/Toronto')
    )
    RETURNING
        behavior_log.id,
        behavior_log.profile,
        behavior_log.behavior,
        behavior_log.category,
        behavior_log.log_date_time;
END;
$$;

GRANT EXECUTE ON FUNCTION af_log_behavior(text, text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_get_behavior_log.sql
-- -----------------------------------------------------------------------------
-- Call sites (reports):
--   reports/behavior_log.html — list mode (today) and graph mode (date range).

-- Returns behavior_log rows for a profile between inclusive start/end (America/Toronto wall clock).
-- Ordered most recent first.

CREATE OR REPLACE FUNCTION af_get_behavior_log(
    p_profile text,
    p_start_date_time timestamp,
    p_end_date_time timestamp
)
RETURNS TABLE (
    id bigint,
    profile text,
    behavior text,
    category text,
    log_date_time timestamp
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
    SELECT
        bl.id,
        bl.profile,
        bl.behavior,
        bl.category,
        bl.log_date_time
    FROM behavior_log bl
    WHERE bl.profile = p_profile
      AND bl.log_date_time >= p_start_date_time
      AND bl.log_date_time < p_end_date_time
    ORDER BY bl.log_date_time DESC, bl.id DESC;
$$;

GRANT EXECUTE ON FUNCTION af_get_behavior_log(text, timestamp, timestamp) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_update_behavior_log_time.sql
-- -----------------------------------------------------------------------------
-- Call sites (reports):
--   reports/behavior_log.html — parent taps a list item to edit that event's log time.

-- Updates log_date_time for one behavior_log row (America/Toronto wall clock).
-- Returns the updated row.

CREATE OR REPLACE FUNCTION af_update_behavior_log_time(
    p_id bigint,
    p_log_date_time timestamp
)
RETURNS TABLE (
    id bigint,
    profile text,
    behavior text,
    category text,
    log_date_time timestamp
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    IF p_id IS NULL THEN
        RAISE EXCEPTION 'p_id is required';
    END IF;
    IF p_log_date_time IS NULL THEN
        RAISE EXCEPTION 'p_log_date_time is required';
    END IF;

    RETURN QUERY
    UPDATE behavior_log bl
    SET log_date_time = p_log_date_time
    WHERE bl.id = p_id
    RETURNING
        bl.id,
        bl.profile,
        bl.behavior,
        bl.category,
        bl.log_date_time;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'behavior_log row not found for id %', p_id;
    END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_update_behavior_log_time(bigint, timestamp) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_delete_behavior_log.sql
-- -----------------------------------------------------------------------------
-- Call sites (reports):
--   reports/behavior_log.html — parent taps trash while editing a list item to delete that log row.

-- Deletes one behavior_log row by id.
-- Returns the deleted row.

CREATE OR REPLACE FUNCTION af_delete_behavior_log(
    p_id bigint
)
RETURNS TABLE (
    id bigint,
    profile text,
    behavior text,
    category text,
    log_date_time timestamp
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    IF p_id IS NULL THEN
        RAISE EXCEPTION 'p_id is required';
    END IF;

    RETURN QUERY
    DELETE FROM behavior_log bl
    WHERE bl.id = p_id
    RETURNING
        bl.id,
        bl.profile,
        bl.behavior,
        bl.category,
        bl.log_date_time;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'behavior_log row not found for id %', p_id;
    END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_delete_behavior_log(bigint) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_web_list_tasks.sql
-- -----------------------------------------------------------------------------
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


-- -----------------------------------------------------------------------------
-- FILE: af_web_report_assignments.sql
-- -----------------------------------------------------------------------------
-- Call sites (parent reports, this repo):
--   reports/daily_progress_report.html — today's required and practice lists.
--   reports/index.html — home progress counts and chore titles.
--   reports/schedule.html — week grid.
--   reports/schedule_editor.html — weekly schedule editor.
-- All web assignments for one profile, including checklist and disabled rows.

CREATE OR REPLACE FUNCTION af_web_report_assignments(p_profile text)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_rows jsonb;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;

  SELECT COALESCE(jsonb_agg(item ORDER BY section_order, sort_order), '[]'::jsonb)
  INTO v_rows
  FROM (
    SELECT
      CASE a.section
        WHEN 'required' THEN 1
        WHEN 'optional' THEN 2
        WHEN 'bonus' THEN 3
        WHEN 'checklist' THEN 4
        ELSE 5
      END AS section_order,
      a.sort_order,
      jsonb_build_object(
        'section', a.section,
        'title', a.title,
        'launch', a.launch,
        'enabled', a.enabled,
        'sortOrder', a.sort_order,
        'stars', a.stars,
        'url', a.url,
        'webGame', a.web_game,
        'totalQuestions', a.total_questions,
        'displayDays', a.display_days,
        'chromePage', a.chrome_page,
        'videoSequence', a.video_sequence,
        'video', a.video,
        'description', a.description,
        'verifyKind', a.verify_kind,
        'verifyParams', COALESCE(a.verify_params, '{}'::jsonb)
      ) AS item
    FROM web_assignments a
    WHERE a.profile = v_profile
  ) listed;

  RETURN COALESCE(v_rows, '[]'::jsonb);
END;
$$;

GRANT EXECUTE ON FUNCTION af_web_report_assignments(text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_web_save_schedule.sql
-- -----------------------------------------------------------------------------
-- Call site: reports/schedule_editor.html on main.
-- Updates web_assignments for the web home list.
-- Syncs checklist into user_data when rows include checklist section.

CREATE OR REPLACE FUNCTION af_web_save_schedule(
  p_profile text,
  p_rows jsonb,
  p_replace_checklist boolean DEFAULT false
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  r record;
  v_launch text;
  v_section text;
  v_n int;
  v_updated boolean;
  v_checklist_saved boolean := false;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF p_rows IS NULL OR jsonb_typeof(p_rows) <> 'array' THEN
    RAISE EXCEPTION 'p_rows must be a json array';
  END IF;

  FOR r IN
    SELECT *
    FROM jsonb_to_recordset(p_rows) AS x(
      section text,
      title text,
      launch text,
      enabled boolean,
      display_days text,
      stars int,
      total_questions int,
      url text,
      web_game boolean,
      description text,
      verify_kind text,
      verify_params jsonb
    )
  LOOP
    v_section := lower(trim(r.section));
    IF v_section IS NULL OR v_section NOT IN ('required', 'optional', 'checklist') THEN
      CONTINUE;
    END IF;
    IF r.title IS NULL OR btrim(r.title) = '' THEN
      CONTINUE;
    END IF;

    IF v_section = 'checklist' THEN
      v_checklist_saved := true;
      v_launch := NULL;
    ELSE
      v_launch := nullif(btrim(r.launch), '');
      IF v_launch IS NOT NULL THEN
        INSERT INTO web_games (launch) VALUES (v_launch) ON CONFLICT DO NOTHING;
      END IF;
    END IF;

    v_updated := false;

    UPDATE web_assignments
    SET enabled = COALESCE(r.enabled, enabled),
        display_days = nullif(btrim(r.display_days), ''),
        stars = r.stars,
        total_questions = r.total_questions,
        url = COALESCE(nullif(btrim(r.url), ''), url),
        web_game = COALESCE(r.web_game, web_game),
        description = COALESCE(nullif(btrim(r.description), ''), description),
        verify_kind = nullif(btrim(r.verify_kind), ''),
        verify_params = COALESCE(r.verify_params, verify_params)
    WHERE profile = v_profile
      AND section = v_section
      AND title = r.title
      AND (
        v_section = 'checklist'
        OR launch IS NOT DISTINCT FROM v_launch
      );
    GET DIAGNOSTICS v_n = ROW_COUNT;
    IF v_n > 0 THEN
      v_updated := true;
    ELSIF v_section <> 'checklist'
      AND v_launch IS NOT NULL
      AND (
        SELECT count(*)
        FROM web_assignments
        WHERE profile = v_profile
          AND section = v_section
          AND title = r.title
      ) = 1
    THEN
      UPDATE web_assignments
      SET enabled = COALESCE(r.enabled, enabled),
          display_days = nullif(btrim(r.display_days), ''),
          stars = r.stars,
          total_questions = r.total_questions,
          url = COALESCE(nullif(btrim(r.url), ''), url),
          web_game = COALESCE(r.web_game, web_game),
          description = COALESCE(nullif(btrim(r.description), ''), description),
          launch = v_launch,
          verify_kind = nullif(btrim(r.verify_kind), ''),
          verify_params = COALESCE(r.verify_params, verify_params)
      WHERE profile = v_profile
        AND section = v_section
        AND title = r.title;
      GET DIAGNOSTICS v_n = ROW_COUNT;
      v_updated := v_n > 0;
    END IF;

    IF NOT v_updated THEN
      INSERT INTO web_assignments (
        profile, section, launch, title, enabled, sort_order, stars, url,
        web_game, total_questions, display_days, description, verify_kind, verify_params
      )
      VALUES (
        v_profile,
        v_section,
        v_launch,
        r.title,
        COALESCE(r.enabled, true),
        COALESCE((
          SELECT max(sort_order)
          FROM web_assignments
          WHERE profile = v_profile AND section = v_section
        ), 0) + 1,
        r.stars,
        nullif(btrim(r.url), ''),
        COALESCE(r.web_game, false),
        r.total_questions,
        nullif(btrim(r.display_days), ''),
        nullif(btrim(r.description), ''),
        nullif(btrim(r.verify_kind), ''),
        r.verify_params
      );
      IF v_section = 'checklist' THEN
        v_checklist_saved := true;
      END IF;
    END IF;
  END LOOP;

  IF COALESCE(p_replace_checklist, false) THEN
    DELETE FROM web_assignments a
    WHERE a.profile = v_profile
      AND a.section = 'checklist'
      AND NOT EXISTS (
        SELECT 1
        FROM jsonb_to_recordset(p_rows) AS x(section text, title text)
        WHERE lower(trim(x.section)) = 'checklist'
          AND x.title = a.title
      );
    v_checklist_saved := true;
  END IF;

  IF v_checklist_saved OR EXISTS (
    SELECT 1
    FROM jsonb_to_recordset(p_rows) AS x(section text)
    WHERE lower(trim(x.section)) = 'checklist'
  ) THEN
    PERFORM af_update_tasks_from_config_checklist(v_profile);
  END IF;

  -- Refresh required tasks so a FamilyChecker URL/file change reopens lesson-gated
  -- launches (read aloud, UFLI word chain, irregular words) when content keys differ.
  IF EXISTS (
    SELECT 1
    FROM jsonb_to_recordset(p_rows) AS x(section text, launch text)
    WHERE lower(trim(x.section)) = 'required'
      AND (
        nullif(btrim(x.launch), '') IN ('readAloud', 'ufliWordChains', 'ufliIrregularWords')
        OR nullif(btrim(x.launch), '') LIKE 'choreUfliSentence%'
      )
  ) THEN
    PERFORM af_update_tasks_from_config_required(v_profile);
  END IF;
END;
$$;

GRANT EXECUTE ON FUNCTION af_web_save_schedule(text, jsonb, boolean) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_web_remove_assignment.sql
-- -----------------------------------------------------------------------------
-- Removes one web_assignments row by profile, section, and launch.
-- Match is not the title, so a sentence task can be removed before a new title is added.
-- Does not write user_data. Call af_update_tasks_from_config_required afterward.

CREATE OR REPLACE FUNCTION af_web_remove_assignment(
  p_profile text,
  p_section text,
  p_launch text
)
RETURNS int
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_section text := lower(trim(p_section));
  v_launch text := nullif(btrim(p_launch), '');
  v_n int;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_section IS NULL OR v_section NOT IN ('required', 'optional', 'bonus', 'checklist') THEN
    RAISE EXCEPTION 'Invalid section: %', p_section;
  END IF;
  IF v_launch IS NULL THEN
    RAISE EXCEPTION 'p_launch is required';
  END IF;

  DELETE FROM web_assignments
  WHERE profile = v_profile
    AND section = v_section
    AND launch = v_launch;

  GET DIAGNOSTICS v_n = ROW_COUNT;
  RETURN v_n;
END;
$$;

GRANT EXECUTE ON FUNCTION af_web_remove_assignment(text, text, text) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_web_add_assignment.sql
-- -----------------------------------------------------------------------------
-- Adds one web_assignments row. Inserts the launch into web_games when it is missing.
-- Does not write user_data. Call af_update_tasks_from_config_required afterward.

CREATE OR REPLACE FUNCTION af_web_add_assignment(
  p_profile text,
  p_section text,
  p_launch text,
  p_title text,
  p_url text,
  p_sort_order int,
  p_stars int,
  p_description text,
  p_web_game boolean
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_section text := lower(trim(p_section));
  v_launch text := nullif(btrim(p_launch), '');
  v_title text := nullif(btrim(p_title), '');
  v_sort int;
BEGIN
  IF v_profile IS NULL OR v_profile = '' OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile: %', p_profile;
  END IF;
  IF v_section IS NULL OR v_section NOT IN ('required', 'optional', 'bonus', 'checklist') THEN
    RAISE EXCEPTION 'Invalid section: %', p_section;
  END IF;
  IF v_launch IS NULL THEN
    RAISE EXCEPTION 'p_launch is required';
  END IF;
  IF v_title IS NULL THEN
    RAISE EXCEPTION 'p_title is required';
  END IF;

  INSERT INTO web_games (launch) VALUES (v_launch) ON CONFLICT DO NOTHING;

  v_sort := p_sort_order;
  IF v_sort IS NULL THEN
    SELECT COALESCE(max(sort_order), 0) + 1
      INTO v_sort
    FROM web_assignments
    WHERE profile = v_profile
      AND section = v_section;
  END IF;

  INSERT INTO web_assignments (
    profile, section, launch, title, enabled, sort_order, stars, url,
    web_game, description
  )
  VALUES (
    v_profile,
    v_section,
    v_launch,
    v_title,
    true,
    v_sort,
    p_stars,
    nullif(btrim(p_url), ''),
    COALESCE(p_web_game, false),
    nullif(btrim(p_description), '')
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_web_add_assignment(text, text, text, text, text, int, int, text, boolean) TO anon, authenticated, service_role;


-- -----------------------------------------------------------------------------
-- FILE: af_mental_math.sql
-- -----------------------------------------------------------------------------
-- Call sites:
--   app/src/main/assets/html/mentalMath.html — save each answer, then the finished run; load the best score.
--   reports/mental_math_report.html — finished runs for the time and accuracy graphs.

-- Saves one Mental Math run. The same p_token updates the row as each answer arrives.
-- A finished run stores answering time, first-try incorrect count, and every answer.

CREATE OR REPLACE FUNCTION af_mental_math_save(
  p_profile text,
  p_token text,
  p_started_at timestamptz,
  p_elapsed_ms int,
  p_answers jsonb,
  p_complete boolean
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_token text := nullif(btrim(p_token), '');
  v_answers jsonb := '[]'::jsonb;
  v_elem jsonb;
  v_given text;
  v_expected int;
  v_ms int;
  v_ok boolean;
  v_correct int := 0;
  v_incorrect int := 0;
  v_count int;
  v_elapsed int;
  v_accuracy numeric(5,1);
  v_id bigint;
  v_existing_profile text;
  v_existing_complete boolean;
  v_prev_acc numeric(5,1);
  v_prev_ms int;
  v_beat boolean := false;
  v_best_acc numeric(5,1);
  v_best_ms int;
  r record;
BEGIN
  IF v_profile IS NULL OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile';
  END IF;
  IF v_token IS NULL THEN
    RAISE EXCEPTION 'p_token is required';
  END IF;
  IF p_started_at IS NULL THEN
    RAISE EXCEPTION 'p_started_at is required';
  END IF;
  IF p_elapsed_ms IS NULL OR p_elapsed_ms < 0 THEN
    RAISE EXCEPTION 'p_elapsed_ms is required';
  END IF;
  IF p_answers IS NULL OR jsonb_typeof(p_answers) <> 'array' THEN
    RAISE EXCEPTION 'p_answers must be a json array';
  END IF;

  v_count := jsonb_array_length(p_answers);
  IF v_count < 1 OR v_count > 60 THEN
    RAISE EXCEPTION 'unexpected answer count';
  END IF;

  FOR r IN
    SELECT value FROM jsonb_array_elements(p_answers) AS e(value)
  LOOP
    v_elem := r.value;
    IF nullif(btrim(v_elem->>'question'), '') IS NULL THEN
      RAISE EXCEPTION 'each answer needs a question';
    END IF;
    IF COALESCE(v_elem->>'expected', '') !~ '^[0-9]+$' THEN
      RAISE EXCEPTION 'each answer needs an expected number';
    END IF;
    v_expected := (v_elem->>'expected')::int;
    IF v_expected < 0 OR v_expected > 20 THEN
      RAISE EXCEPTION 'expected answer out of range';
    END IF;
    v_given := left(btrim(COALESCE(v_elem->>'given', '')), 8);
    v_ok := CASE
      WHEN v_given ~ '^[0-9]{1,2}$' THEN v_given::int = v_expected
      ELSE false
    END;
    v_ms := CASE
      WHEN COALESCE(v_elem->>'ms', '') ~ '^[0-9]+$' THEN (v_elem->>'ms')::int
      ELSE 0
    END;
    IF v_ok THEN
      v_correct := v_correct + 1;
    ELSE
      v_incorrect := v_incorrect + 1;
    END IF;
    v_answers := v_answers || jsonb_build_array(jsonb_build_object(
      'question', left(btrim(v_elem->>'question'), 40),
      'expected', v_expected,
      'given', v_given,
      'correct', v_ok,
      'answeredAt', left(COALESCE(v_elem->>'answeredAt', ''), 40),
      'ms', v_ms
    ));
  END LOOP;

  v_elapsed := GREATEST(
    p_elapsed_ms,
    COALESCE((v_answers->(v_count - 1)->>'ms')::int, 0)
  );
  v_accuracy := round(100.0 * v_correct / v_count, 1);

  SELECT profile, complete
    INTO v_existing_profile, v_existing_complete
  FROM mental_math_runs
  WHERE client_token = v_token;

  IF FOUND THEN
    IF v_existing_profile IS DISTINCT FROM v_profile THEN
      RAISE EXCEPTION 'run token belongs to another profile';
    END IF;
    IF v_existing_complete THEN
      RAISE EXCEPTION 'that game is already finished';
    END IF;
    UPDATE mental_math_runs
    SET started_at = p_started_at,
        finished_at = CASE WHEN COALESCE(p_complete, false) THEN p_started_at + (v_elapsed * interval '1 millisecond') ELSE NULL END,
        elapsed_ms = v_elapsed,
        correct_count = v_correct,
        incorrect_count = v_incorrect,
        question_count = v_count,
        accuracy_pct = v_accuracy,
        answers = v_answers,
        complete = COALESCE(p_complete, false)
    WHERE client_token = v_token
    RETURNING id INTO v_id;
  ELSE
    INSERT INTO mental_math_runs (
      profile, client_token, started_at, finished_at, elapsed_ms,
      correct_count, incorrect_count, question_count, accuracy_pct, answers, complete
    )
    VALUES (
      v_profile,
      v_token,
      p_started_at,
      CASE WHEN COALESCE(p_complete, false) THEN p_started_at + (v_elapsed * interval '1 millisecond') ELSE NULL END,
      v_elapsed,
      v_correct,
      v_incorrect,
      v_count,
      v_accuracy,
      v_answers,
      COALESCE(p_complete, false)
    )
    RETURNING id INTO v_id;
  END IF;

  DELETE FROM mental_math_runs
  WHERE profile = v_profile
    AND NOT complete
    AND id <> v_id
    AND started_at < now() - interval '2 days';

  IF COALESCE(p_complete, false) THEN
    SELECT accuracy_pct, elapsed_ms
      INTO v_prev_acc, v_prev_ms
    FROM mental_math_runs
    WHERE profile = v_profile
      AND complete
      AND id <> v_id
    ORDER BY accuracy_pct DESC, elapsed_ms ASC, id ASC
    LIMIT 1;

    v_beat := v_prev_acc IS NULL
      OR v_accuracy > v_prev_acc
      OR (v_accuracy = v_prev_acc AND v_elapsed < v_prev_ms);
  END IF;

  SELECT accuracy_pct, elapsed_ms
    INTO v_best_acc, v_best_ms
  FROM mental_math_runs
  WHERE profile = v_profile
    AND complete
  ORDER BY accuracy_pct DESC, elapsed_ms ASC, id ASC
  LIMIT 1;

  RETURN jsonb_build_object(
    'id', v_id,
    'elapsedMs', v_elapsed,
    'correct', v_correct,
    'incorrect', v_incorrect,
    'accuracy', v_accuracy,
    'complete', COALESCE(p_complete, false),
    'beat', v_beat,
    'best', CASE
      WHEN v_best_acc IS NULL THEN NULL
      ELSE jsonb_build_object('elapsedMs', v_best_ms, 'accuracy', v_best_acc)
    END
  );
END;
$$;

GRANT EXECUTE ON FUNCTION af_mental_math_save(text, text, timestamptz, int, jsonb, boolean) TO anon, authenticated, service_role;


-- Best finished run (higher accuracy, then faster time) and the most recent finished run.

CREATE OR REPLACE FUNCTION af_mental_math_best(p_profile text)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_best jsonb;
  v_last jsonb;
BEGIN
  IF v_profile IS NULL OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile';
  END IF;

  SELECT jsonb_build_object(
    'id', id,
    'finishedAt', finished_at,
    'elapsedMs', elapsed_ms,
    'correct', correct_count,
    'incorrect', incorrect_count,
    'accuracy', accuracy_pct
  )
    INTO v_best
  FROM mental_math_runs
  WHERE profile = v_profile
    AND complete
  ORDER BY accuracy_pct DESC, elapsed_ms ASC, id ASC
  LIMIT 1;

  SELECT jsonb_build_object(
    'id', id,
    'finishedAt', finished_at,
    'elapsedMs', elapsed_ms,
    'correct', correct_count,
    'incorrect', incorrect_count,
    'accuracy', accuracy_pct
  )
    INTO v_last
  FROM mental_math_runs
  WHERE profile = v_profile
    AND complete
  ORDER BY finished_at DESC, id DESC
  LIMIT 1;

  RETURN jsonb_build_object('best', v_best, 'last', v_last);
END;
$$;

GRANT EXECUTE ON FUNCTION af_mental_math_best(text) TO anon, authenticated, service_role;


-- Finished runs, oldest first, for the parent graphs. Includes each answer.

CREATE OR REPLACE FUNCTION af_mental_math_history(
  p_profile text,
  p_limit int DEFAULT 180
)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_profile text := upper(trim(p_profile));
  v_limit int := LEAST(GREATEST(COALESCE(p_limit, 180), 1), 400);
  v_rows jsonb;
BEGIN
  IF v_profile IS NULL OR v_profile NOT IN ('AM', 'BM', 'TE') THEN
    RAISE EXCEPTION 'Invalid profile';
  END IF;

  SELECT COALESCE(jsonb_agg(item ORDER BY finished_at, id), '[]'::jsonb)
    INTO v_rows
  FROM (
    SELECT
      id,
      finished_at,
      jsonb_build_object(
        'id', id,
        'startedAt', started_at,
        'finishedAt', finished_at,
        'elapsedMs', elapsed_ms,
        'correct', correct_count,
        'incorrect', incorrect_count,
        'questionCount', question_count,
        'accuracy', accuracy_pct,
        'answers', answers
      ) AS item
    FROM mental_math_runs
    WHERE profile = v_profile
      AND complete
    ORDER BY finished_at DESC, id DESC
    LIMIT v_limit
  ) recent;

  RETURN COALESCE(v_rows, '[]'::jsonb);
END;
$$;

GRANT EXECUTE ON FUNCTION af_mental_math_history(text, int) TO anon, authenticated, service_role;


