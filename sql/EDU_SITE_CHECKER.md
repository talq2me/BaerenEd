# Edu site progress + daily goals

## Kid checkoff → one FamilyChecker scrape

1. Kids open **Edu Sites** from the web hub ([`index.html`](../index.html) → Edu Sites, or [`eduSites.html`](../eduSites.html)).
2. They check off each site as they finish (progress saves; close/reopen anytime).
3. When all are checked, **All done** → “Are you sure you completed all sites' work?”
4. Yes calls `af_confirm_edu_sites_all_done` → one webhook:
   `{"profile","date","kind":"edu_site_check","push_aura":true}`
5. FamilyChecker scrapes that profile into `af_upsert_edu_site_progress`.
6. Keep Vault **`edu_site_checker_webhook_bearer`** for that outbound ping.

**Aura spelling:** the payload sets `push_aura: true`. FamilyChecker must treat that as “also run the Aura board push (B(d))” for this profile’s spelling results. Without that RUNBOOK tweak, the scrape still updates Supabase but will not push the frame.

Scrapers still post snapshots via Auth (`edu_site_scraper_email`). Goals are evaluated from `verify_kind` / `verify_params` after the scrape (parent report / force-verify still work).

## One-time setup

1. Create a Supabase Auth user for the scraper (email + password), like the other bot accounts.
2. In SQL Editor, store that email in Vault (name `edu_site_scraper_email`, value = the email). Example:
   `select vault.create_secret('<scraper email>', 'edu_site_scraper_email');`
3. Run [`edu_site_progress_setup.sql`](edu_site_progress_setup.sql) (tables).
4. Deploy RPCs: paste [`deploy_edu_sites_checkoff.sql`](deploy_edu_sites_checkoff.sql) (or full `supabase_functions_create.sql`).
5. Ensure Vault **`edu_site_checker_webhook_bearer`** is the Cursor automation token.

## Scraper call

1. Sign in (once, then refresh as needed):

```http
POST https://xvnosesmkoahykndbzgy.supabase.co/auth/v1/token?grant_type=password
apikey: <supabase anon key>
Content-Type: application/json
```

```json
{ "email": "<scraper email>", "password": "<scraper password>" }
```

2. Post the snapshot with the returned `access_token`:

```http
POST https://xvnosesmkoahykndbzgy.supabase.co/rest/v1/rpc/af_upsert_edu_site_progress
apikey: <supabase anon key>
Authorization: Bearer <access_token>
Content-Type: application/json
```

```json
{
  "p_site_kind": "rallye_lecture",
  "p_raw": {
    "student": "BM",
    "scraped_at": "2026-11-21T16:32:21.207Z",
    "source_url": "https://rallye-lecture.fr/eleve-resultats/",
    "livres_lus": 97,
    "reussite_du_moment_pct": 72,
    "badges_obtenus": 19,
    "derniers_livres_count": 4,
    "derniers_livres_avg_pct": 80,
    "derniers_livres": []
  }
}
```

### Function signature

```sql
af_upsert_edu_site_progress(
  p_site_kind text,
  p_raw jsonb,
  p_profile text DEFAULT NULL,
  p_metrics jsonb DEFAULT NULL,
  p_value_mode text DEFAULT NULL,
  p_source text DEFAULT NULL
) RETURNS jsonb
```

- Profile from `p_profile` or `p_raw.student` (`AM` / `BM` / `TE` only — no real names).
- Stores full `p_raw` on `edu_site_progress_snapshots.raw`.
- Extracts metrics (Rallye: `books` ← `livres_lus`, plus `books_today` vs prior day).
- Evaluates visible-today assignments for that `verify_kind`.
- Returns `{ profile, snapshot_id, metrics, goals: [...] }`.

## Goals on assignments

| Field | Role |
|---|---|
| `verify_kind` | Site family (`rallye_lecture`, `motoufo`, `anton`, `northstar_math`, …) |
| `verify_params` | Goal numbers / mode for that assignment |

Kid checkoff no longer waits for `goal_met`. Scrape results still drive parent verification views and `edu_site_daily_goals`.

## Deploy helper

Paste [`deploy_edu_sites_checkoff.sql`](deploy_edu_sites_checkoff.sql) to install:

- `af_get_edu_sites_checkoff`
- `af_set_edu_site_checkoff`
- `af_confirm_edu_sites_all_done`
- updated `af_maybe_enqueue_edu_site_checker`
- honor-system updates in checklist / task completion RPCs
