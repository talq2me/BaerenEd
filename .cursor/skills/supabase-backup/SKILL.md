---
name: supabase-backup
description: >-
  Run a logical Supabase Postgres backup for BaerenEd via sql/backup_supabase_db.ps1.
  Use when the user asks to make/take/run a Supabase backup, dump the database,
  or back up Postgres.
---

# Supabase backup (BaerenEd)

## Do this

1. From the **repo root**, run the PowerShell backup script (preferred on Windows):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File sql/backup_supabase_db.ps1
```

2. If the user asks for schema only:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File sql/backup_supabase_db.ps1 -SchemaOnly
```

3. On Git Bash/WSL only if PowerShell is unavailable:

```bash
bash sql/backup_supabase_db.sh
```

4. Report the output path and size from the script. Default dumps go under `backups/supabase/full/` (or `.../schema/`). That directory is gitignored.

## Credentials

- Read from `local.properties` (gitignored): `SUPABASE_DATABASE_URL`, or `SUPABASE_URL` + `SUPABASE_DB_PASSWORD` + `SUPABASE_DB_POOLER_HOST`.
- Optional: `BACKUP_DIR`, `KEEP_DAYS` (default 14).
- Do **not** print passwords or full connection strings in chat.
- Details: `sql/BACKUP.md`.

## Custom output path

If the user names a destination, set `BACKUP_DIR` in `local.properties` for that run only by passing a temp properties copy, or tell them dumps land under `backups/supabase/` and offer to move/copy the new `.dump` to their path after success.

## Do not

- Do not invent a new dump command if the script exists.
- Do not commit backup files.
- Do not use the transaction pooler (port 6543).
