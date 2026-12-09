-- Stamp game_indices.lesson_passed_<launch> so the required task stays complete
-- across daily resets until FamilyChecker changes the lesson content key.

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
  v_gi_key text;
BEGIN
  IF v_profile NOT IN ('AM', 'BM', 'TE') OR v_launch = '' THEN
    RETURN NULL;
  END IF;

  v_key := af_lesson_content_key(v_profile, v_launch, p_url);
  IF v_key IS NULL OR btrim(v_key) = '' THEN
    RETURN NULL;
  END IF;

  v_gi_key := 'lesson_passed_' || v_launch;

  UPDATE user_data
  SET game_indices = COALESCE(game_indices, '{}'::jsonb) || jsonb_build_object(v_gi_key, v_key),
      last_updated = (NOW() AT TIME ZONE 'America/Toronto')
  WHERE profile = v_profile;

  RETURN v_key;
END;
$$;

GRANT EXECUTE ON FUNCTION af_mark_lesson_passed(text, text, text) TO anon, authenticated, service_role;
