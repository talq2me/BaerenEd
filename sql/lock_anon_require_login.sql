-- Paste into Supabase SQL editor.
-- Effect: the anon API key alone can no longer read/write your data or call RPCs.
-- Callers must be signed in (authenticated JWT). Service role (Edge Functions) still works.
-- Your web app already signs in on the setup page; parent reports sign in from
-- reports/index.html Configuration; FamilyChecker signs in as the bot user.
-- After this, rotate the anon key if it was exposed in a chat.

-- ---------------------------------------------------------------------------
-- 1) Tables: only the authenticated role may use them
-- ---------------------------------------------------------------------------
DO $$
DECLARE
  t text;
  tables text[] := ARRAY[
    'user_data',
    'reward_time_log',
    'behavior_log',
    'collector_card_days',
    'settings',
    'devices',
    'image_uploads',
    'reading_passages',
    'reading_days',
    'reading_audio_reviews',
    'spelling_dictation_reviews',
    'edu_site_checker_runs',
    'edu_site_progress_snapshots',
    'edu_site_daily_goals',
    'web_games',
    'web_assignments',
    'mental_math_runs',
    'reward_spinner'
  ];
  pol record;
BEGIN
  FOREACH t IN ARRAY tables LOOP
    IF to_regclass('public.' || t) IS NULL THEN
      CONTINUE;
    END IF;

    EXECUTE format('ALTER TABLE public.%I ENABLE ROW LEVEL SECURITY', t);
    EXECUTE format('ALTER TABLE public.%I FORCE ROW LEVEL SECURITY', t);

    FOR pol IN
      SELECT policyname
      FROM pg_policies
      WHERE schemaname = 'public' AND tablename = t
    LOOP
      EXECUTE format('DROP POLICY IF EXISTS %I ON public.%I', pol.policyname, t);
    END LOOP;

    EXECUTE format(
      'CREATE POLICY %I ON public.%I FOR ALL TO authenticated USING (true) WITH CHECK (true)',
      'authenticated_all_' || t,
      t
    );

    EXECUTE format('REVOKE ALL ON TABLE public.%I FROM anon', t);
    EXECUTE format(
      'GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.%I TO authenticated, service_role',
      t
    );
  END LOOP;
END $$;

-- ---------------------------------------------------------------------------
-- 2) RPCs: anon may not execute; signed-in users + service role still can
-- ---------------------------------------------------------------------------
DO $$
DECLARE
  r record;
BEGIN
  FOR r IN
    SELECT n.nspname AS schema_name,
           p.proname AS func_name,
           pg_get_function_identity_arguments(p.oid) AS args
    FROM pg_proc p
    JOIN pg_namespace n ON n.oid = p.pronamespace
    WHERE n.nspname = 'public'
      AND p.prokind = 'f'
  LOOP
    EXECUTE format(
      'REVOKE ALL ON FUNCTION %I.%I(%s) FROM anon',
      r.schema_name, r.func_name, r.args
    );
    EXECUTE format(
      'GRANT EXECUTE ON FUNCTION %I.%I(%s) TO authenticated, service_role',
      r.schema_name, r.func_name, r.args
    );
  END LOOP;
END $$;

-- ---------------------------------------------------------------------------
-- 3) Storage writes: require login (keep public read for spelling-audio clips)
-- ---------------------------------------------------------------------------
DROP POLICY IF EXISTS "Allow anon upload chore-videos" ON storage.objects;
DROP POLICY IF EXISTS "Allow anon update chore-videos" ON storage.objects;
DROP POLICY IF EXISTS "Allow anon delete chore-videos" ON storage.objects;
DROP POLICY IF EXISTS "Allow anon upload spelling-audio" ON storage.objects;
DROP POLICY IF EXISTS "Allow anon update spelling-audio" ON storage.objects;
DROP POLICY IF EXISTS "Allow anon delete spelling-audio" ON storage.objects;

DROP POLICY IF EXISTS "authenticated upload chore-videos" ON storage.objects;
DROP POLICY IF EXISTS "authenticated update chore-videos" ON storage.objects;
DROP POLICY IF EXISTS "authenticated delete chore-videos" ON storage.objects;
DROP POLICY IF EXISTS "authenticated upload spelling-audio" ON storage.objects;
DROP POLICY IF EXISTS "authenticated update spelling-audio" ON storage.objects;
DROP POLICY IF EXISTS "authenticated delete spelling-audio" ON storage.objects;

CREATE POLICY "authenticated upload chore-videos"
ON storage.objects FOR INSERT TO authenticated
WITH CHECK (bucket_id = 'chore-videos');

CREATE POLICY "authenticated update chore-videos"
ON storage.objects FOR UPDATE TO authenticated
USING (bucket_id = 'chore-videos')
WITH CHECK (bucket_id = 'chore-videos');

CREATE POLICY "authenticated delete chore-videos"
ON storage.objects FOR DELETE TO authenticated
USING (bucket_id = 'chore-videos');

CREATE POLICY "authenticated upload spelling-audio"
ON storage.objects FOR INSERT TO authenticated
WITH CHECK (bucket_id = 'spelling-audio');

CREATE POLICY "authenticated update spelling-audio"
ON storage.objects FOR UPDATE TO authenticated
USING (bucket_id = 'spelling-audio')
WITH CHECK (bucket_id = 'spelling-audio');

CREATE POLICY "authenticated delete spelling-audio"
ON storage.objects FOR DELETE TO authenticated
USING (bucket_id = 'spelling-audio');

-- Optional: also hide chore videos from anonymous download
DROP POLICY IF EXISTS "Allow public read chore-videos" ON storage.objects;
DROP POLICY IF EXISTS "authenticated read chore-videos" ON storage.objects;
CREATE POLICY "authenticated read chore-videos"
ON storage.objects FOR SELECT TO authenticated
USING (bucket_id = 'chore-videos');

-- spelling-audio public read stays (word clips in the app)
-- "Allow public read spelling-audio" is left in place if it already exists.
