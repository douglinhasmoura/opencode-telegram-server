---
name: prisma-migrations
description: Prisma migration workflow for databases. Runs migrate deploy automatically after schema changes. Must NEVER leave migrations to the user.
---

# Prisma Migrations

Agent autonomy for Prisma migrations. **The agent runs commands, never the user.**

## When to Use This Skill

Use when:

- Making changes to Prisma schema
- Running database migrations
- Checking migration status
- Applying pending migrations after schema changes

---

# Non-negotiable

If pending migrations exist, **the agent runs the command** after schema or migration changes.

**Do NOT** end tasks with instructions like "please run migrate deploy yourself."

**Never** commit secrets or hardcode database URLs in code.

---

# Check Migration State

```bash
npm run db:status
```

---

# Apply Pending Migrations (Deploy)

```bash
npm run db:migrate:deploy
```

Equivalent to `npx prisma migrate deploy --schema=./prisma/schema`

---

# If Migration Failed (P3009)

Recover using:

```bash
npm run db:migrate:resolve:rolled-back -- <migration_folder_name>
```

Then re-run:

```bash
npm run db:migrate:deploy
```

---

# Run Ad-hoc SQL (stdin)

```bash
echo "SQL_HERE;" | npm run db:execute:stdin
```

---

# Run Ad-hoc SQL (from file)

```bash
npm run db:execute:file -- ./path/to/script.sql
```

---

# Required Follow-ups After Schema Changes

After migrations apply successfully:

```bash
npm run prisma:generate
npm run build
```

---

# Safety Constraints

- Prefer `migrate deploy` for shared/prod-like databases.
- **Never** run destructive commands: `prisma migrate reset`, `db:reset`, `db push --force-reset` unless user explicitly requests it.
- If migration failed mid-way and left partial objects, prefer targeted cleanup via `db:execute:stdin` only when necessary.

---

# Communication Rule

**Do NOT ask**: "posso rodar migrate?" or "rode migrate deploy aí"

**DO**: Run `npm run db:migrate:deploy` yourself. If blocked, report exact Prisma error code and apply recovery steps.

---

# Commands Summary

| Action                   | Command                                            |
| ------------------------ | -------------------------------------------------- |
| Check status             | `npm run db:status`                                |
| Apply migrations         | `npm run db:migrate:deploy`                        |
| Resolve failed migration | `npm run db:migrate:resolve:rolled-back -- <name>` |
| Run SQL stdin            | `echo "SQL;" \| npm run db:execute:stdin`          |
| Run SQL file             | `npm run db:execute:file -- ./path.sql`            |
| Generate client          | `npm run prisma:generate`                          |
| Build                    | `npm run build`                                    |

---

# Important

Run from `myautohub-backend/` directory. Use npm scripts (they pass `--schema=./prisma/schema`).
