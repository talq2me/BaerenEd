-- AM daily Anton on Edu Sites: do 3 exercises.
-- The checklist title is what she sees on Edu Sites.
-- Goal is met only when exercises finished today >= 3 (compare gte).
-- FamilyChecker/Grok should post that count as exercises (or completed_exercises / exercises_done).
-- BM stays on incomplete <= 0. Apply in the Supabase SQL editor (or via psql).

INSERT INTO web_games (launch) VALUES ('anton')
ON CONFLICT DO NOTHING;

-- Edu Sites only: turn off any required-map Anton tile.
UPDATE web_assignments
SET enabled = false
WHERE profile = 'AM'
  AND section = 'required'
  AND title IN ('Anton practice', 'Do 3 Anton exercises');

INSERT INTO web_assignments (
    profile, section, launch, title, enabled, sort_order, stars, url,
    web_game, chrome_page, description, verify_kind, verify_params, display_days
)
SELECT
    'AM',
    'checklist',
    'anton',
    'Do 3 Anton exercises',
    true,
    33,
    1,
    'https://anton.app',
    false,
    false,
    'Do 3 Anton exercises today. You are done when 3 exercises are finished.',
    'anton',
    '{"metric":"exercises","target":3,"value_mode":"daily","compare":"gte"}'::jsonb,
    NULL
WHERE NOT EXISTS (
    SELECT 1
    FROM web_assignments
    WHERE profile = 'AM'
      AND section = 'checklist'
      AND title IN ('Anton practice', 'Do 3 Anton exercises')
);

-- Rename the old checklist row when the new title is not already there.
UPDATE web_assignments
SET title = 'Do 3 Anton exercises'
WHERE profile = 'AM'
  AND section = 'checklist'
  AND title = 'Anton practice'
  AND NOT EXISTS (
    SELECT 1
    FROM web_assignments
    WHERE profile = 'AM'
      AND section = 'checklist'
      AND title = 'Do 3 Anton exercises'
  );

-- If both titles exist, keep the new one.
UPDATE web_assignments
SET enabled = false
WHERE profile = 'AM'
  AND section = 'checklist'
  AND title = 'Anton practice';

UPDATE web_assignments
SET enabled = true,
    launch = 'anton',
    sort_order = 33,
    stars = 1,
    url = 'https://anton.app',
    web_game = false,
    chrome_page = false,
    description = 'Do 3 Anton exercises today. You are done when 3 exercises are finished.',
    verify_kind = 'anton',
    verify_params = '{"metric":"exercises","target":3,"value_mode":"daily","compare":"gte"}'::jsonb,
    display_days = NULL
WHERE profile = 'AM'
  AND section = 'checklist'
  AND title = 'Do 3 Anton exercises';

-- Keep today's checkmark if the checklist row was still named Anton practice.
UPDATE user_data
SET checklist_items =
  (checklist_items - 'Anton practice')
  || CASE
    WHEN checklist_items ? 'Do 3 Anton exercises' THEN '{}'::jsonb
    ELSE jsonb_build_object('Do 3 Anton exercises', checklist_items->'Anton practice')
  END
WHERE profile = 'AM'
  AND checklist_items ? 'Anton practice';

SELECT af_update_tasks_from_config_required('AM');
SELECT af_update_tasks_from_config_checklist('AM');
