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
