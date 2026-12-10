-- AM daily Anton: checklist edu-site verify goal only (incomplete = 0).
-- Lives under Edu Sites (honor checkoff + FamilyChecker), not the Required map.
-- Open URL from Edu Sites when present. Goal met when incomplete <= 0.
-- Apply in the Supabase SQL editor (or via psql).

INSERT INTO web_games (launch) VALUES ('anton')
ON CONFLICT DO NOTHING;

-- Edu Sites only: turn off any required-map Anton tile.
UPDATE web_assignments
SET enabled = false
WHERE profile = 'AM'
  AND section = 'required'
  AND title = 'Anton practice';

INSERT INTO web_assignments (
    profile, section, launch, title, enabled, sort_order, stars, url,
    web_game, chrome_page, description, verify_kind, verify_params, display_days
)
SELECT
    'AM',
    'checklist',
    'anton',
    'Anton practice',
    true,
    33,
    1,
    'https://anton.app',
    false,
    false,
    'Finish today''s Anton exercises each day. Goal is met when incomplete exercises are 0.',
    'anton',
    '{"metric":"incomplete","target":0,"value_mode":"daily","compare":"lte"}'::jsonb,
    NULL
WHERE NOT EXISTS (
    SELECT 1
    FROM web_assignments
    WHERE profile = 'AM'
      AND section = 'checklist'
      AND title = 'Anton practice'
);

UPDATE web_assignments
SET enabled = true,
    launch = 'anton',
    sort_order = 33,
    stars = 1,
    url = 'https://anton.app',
    web_game = false,
    chrome_page = false,
    description = 'Finish today''s Anton exercises each day. Goal is met when incomplete exercises are 0.',
    verify_kind = 'anton',
    verify_params = '{"metric":"incomplete","target":0,"value_mode":"daily","compare":"lte"}'::jsonb,
    display_days = NULL
WHERE profile = 'AM'
  AND section = 'checklist'
  AND title = 'Anton practice';

SELECT af_update_tasks_from_config_required('AM');
SELECT af_update_tasks_from_config_checklist('AM');
