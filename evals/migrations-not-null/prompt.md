---
description: Zero-downtime required foreign key on a large live table
max_turns: 20
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Our `boards_board` table in PostgreSQL has 40 million rows and the app serves traffic around the
clock. Every board must now belong to a workspace (`workspaces.Workspace`). Add a `workspace`
foreign key to `Board` that ends up required, with its index: update `boards/models.py` and write
the migration files under `boards/migrations/`. Existing boards get backfilled by a separate job
that I will write. You cannot run `manage.py` here.
