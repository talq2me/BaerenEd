-- FAM-22 / Tiffany t77u (28 Nov 2026): BM daily Motoufo goal = 4 slots (dots + key) on the current planet.
-- Data change only (no function change). metric MUST be set: the motoufo default is 'feathers', which we no longer post.
-- Cumulative: the scraper posts p_metrics.slots = lifetime filled slots across unlocked planets; the DB diffs vs the prior day.
-- "Nothing left on the current planet" cannot be expressed in verify_params; edu_post.py credits +4 that day (caught_up_credit) so the goal is met.
-- First snapshot that contains 'slots' is the baseline: the goal can be scored starting the next day.
-- Apply in the Supabase SQL editor, then the assignment appears on BM's checklist.
INSERT INTO web_assignments (
    profile, section, launch, title, enabled, sort_order, stars, url,
    web_game, description, verify_kind, verify_params, display_days
)
SELECT
    'BM',
    'checklist',
    NULL,
    'Complete 4 Motoufo slots',
    true,
    2,
    1,
    'https://motoufo.fr/systeme-planetaire/',
    false,
    'Complete 4 dots or key slots on the current Motoufo planet each day. When that planet has nothing left, the daily goal is already met.',
    'motoufo',
    '{"metric":"slots","target":4,"value_mode":"cumulative","compare":"gte"}'::jsonb,
    NULL
WHERE NOT EXISTS (
    SELECT 1
    FROM web_assignments
    WHERE profile = 'BM'
      AND section = 'checklist'
      AND title = 'Complete 4 Motoufo slots'
);
SELECT af_update_tasks_from_config_checklist('BM');
