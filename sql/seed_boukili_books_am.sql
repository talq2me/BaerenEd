-- AM daily Boukili goal = read 2 books today.
-- Data change only (no function change).
-- Daily: the scraper posts p_metrics.books = books read today (not lifetime).
-- Bot payload uses p_site_kind=boukili, p_value_mode=daily, p_metrics.books.
-- Apply in the Supabase SQL editor (or via psql), then the assignment appears on AM's checklist.
INSERT INTO web_assignments (
    profile, section, launch, title, enabled, sort_order, stars, url,
    web_game, description, verify_kind, verify_params, display_days
)
SELECT
    'AM',
    'checklist',
    NULL,
    'Read 2 Boukili books',
    true,
    1,
    3,
    'https://app.boukili.ca',
    false,
    'Read 2 Boukili books each day. Complete unlocks after the scraper verifies today''s count.',
    'boukili',
    '{"metric":"books","target":2,"value_mode":"daily","compare":"gte"}'::jsonb,
    NULL
WHERE NOT EXISTS (
    SELECT 1
    FROM web_assignments
    WHERE profile = 'AM'
      AND section = 'checklist'
      AND title = 'Read 2 Boukili books'
);

UPDATE web_assignments
SET enabled = true,
    sort_order = 1,
    stars = 3,
    url = 'https://app.boukili.ca',
    description = 'Read 2 Boukili books each day. Complete unlocks after the scraper verifies today''s count.',
    verify_kind = 'boukili',
    verify_params = '{"metric":"books","target":2,"value_mode":"daily","compare":"gte"}'::jsonb,
    display_days = NULL
WHERE profile = 'AM'
  AND section = 'checklist'
  AND title = 'Read 2 Boukili books';

SELECT af_update_tasks_from_config_checklist('AM');
