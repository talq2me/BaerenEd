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
