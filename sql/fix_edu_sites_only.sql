-- One-shot data fix: edu-site tasks belong on Edu Sites only (not Required map).
-- 1) Move AM Anton practice from required → checklist
-- 2) Disable any other required+verify_kind rows that already have a checklist twin
-- 3) For required+verify_kind with no checklist twin, copy into checklist and disable required
-- Apply in Supabase SQL editor after deploying af_web_list_tasks / edu-sites checkoff RPCs.

INSERT INTO web_games (launch) VALUES ('anton')
ON CONFLICT DO NOTHING;

-- AM Anton: checklist only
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
    launch = COALESCE(NULLIF(btrim(launch), ''), 'anton'),
    url = COALESCE(NULLIF(btrim(url), ''), 'https://anton.app'),
    web_game = false,
    chrome_page = false,
    verify_kind = COALESCE(NULLIF(btrim(verify_kind), ''), 'anton'),
    verify_params = COALESCE(
      verify_params,
      '{"metric":"incomplete","target":0,"value_mode":"daily","compare":"lte"}'::jsonb
    ),
    description = COALESCE(
      NULLIF(btrim(description), ''),
      'Finish today''s Anton exercises each day. Goal is met when incomplete exercises are 0.'
    )
WHERE profile = 'AM'
  AND section = 'checklist'
  AND title = 'Anton practice';

-- Any other required+verify_kind: ensure a checklist twin, then disable required.
INSERT INTO web_assignments (
    profile, section, launch, title, enabled, sort_order, stars, url,
    web_game, chrome_page, description, verify_kind, verify_params, display_days
)
SELECT
    r.profile,
    'checklist',
    r.launch,
    r.title,
    true,
    r.sort_order,
    r.stars,
    r.url,
    false,
    false,
    r.description,
    r.verify_kind,
    r.verify_params,
    r.display_days
FROM web_assignments r
WHERE r.section = 'required'
  AND r.enabled
  AND btrim(COALESCE(r.verify_kind, '')) <> ''
  AND NOT EXISTS (
    SELECT 1
    FROM web_assignments c
    WHERE c.profile = r.profile
      AND c.section = 'checklist'
      AND c.title = r.title
  );

UPDATE web_assignments r
SET enabled = false
WHERE r.section = 'required'
  AND btrim(COALESCE(r.verify_kind, '')) <> ''
  AND EXISTS (
    SELECT 1
    FROM web_assignments c
    WHERE c.profile = r.profile
      AND c.section = 'checklist'
      AND c.title = r.title
      AND c.enabled
  );

SELECT af_update_tasks_from_config_required('AM');
SELECT af_update_tasks_from_config_checklist('AM');
SELECT af_update_tasks_from_config_required('BM');
SELECT af_update_tasks_from_config_checklist('BM');
SELECT af_update_tasks_from_config_required('TE');
SELECT af_update_tasks_from_config_checklist('TE');
