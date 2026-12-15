---
name: migrations
description: Write and review Django migrations for PostgreSQL, schema and data, that are safe to run against a live database with the application running, and test them on a real database. Use when a change adds, alters, renames or drops a model, field, index or constraint, or rewrites stored data.
---

# Migrations

Model design (names, types, constraints) follows the `database-schema` skill. This skill covers
changing a schema that already holds data.

## Read what Django will run

- Generate the migration with `python manage.py makemigrations <app> --name <what_changed>`, then
  read its SQL with `python manage.py sqlmigrate <app> <number>`. Judge the locks from the SQL, not
  from the operation names.
- When the generated SQL would lock a large table for long, keep the model state Django expects and
  write the database side yourself: `migrations.SeparateDatabaseAndState(state_operations=[...],
  database_operations=[migrations.RunSQL(...)])`.

## Rules

- Never edit a migration that has run anywhere outside a developer machine. Add a new one.
- Every migration runs while the previous application version still serves traffic. Change in
  steps (expand, then contract) so each version works with the schema before and after it:
  1. Add the new field nullable, or the new model unused.
  2. Deploy code that writes both and reads the new one. Backfill.
  3. Make the field required or add the constraint. Deploy code that no longer uses the old field.
  4. Drop the old column in a later migration.
- Never add a required field in one step. The previous version inserts rows without it, and Django
  drops the temporary default at the end of the migration, so those inserts fail.
- Rename a field only through these steps, or keep the column and rename the attribute with
  `db_column="old_name"`. Never accept the `RenameField` that `makemigrations` offers on a live
  table: the running version still queries the old name.
- Remove a field in 2 releases: first make it nullable and remove it from the model state only
  (`SeparateDatabaseAndState` with `RemoveField` in `state_operations`), then drop the column in a
  later migration.
- Start migrations that take `ACCESS EXCLUSIVE` locks with
  `migrations.RunSQL("SET LOCAL lock_timeout = '5s';", migrations.RunSQL.noop)`, so a blocked
  migration fails instead of stalling all traffic.
- Create indexes on existing tables concurrently, in a migration of their own with
  `atomic = False`: `AddIndexConcurrently` from `django.contrib.postgres.operations`, or
  `RunSQL("CREATE INDEX CONCURRENTLY ...")` inside `SeparateDatabaseAndState` for the index Django
  adds with a `ForeignKey`.
- Add a foreign key to a large table as `NOT VALID` (`RunSQL` with
  `ALTER TABLE ... ADD CONSTRAINT ... FOREIGN KEY ... NOT VALID`), then
  `ALTER TABLE ... VALIDATE CONSTRAINT ...` in a separate migration.
- Make a column `NOT NULL` through a validated check first: `AddConstraintNotValid` with
  `models.CheckConstraint(condition=models.Q(<field>__isnull=False), name=...)`, then
  `ValidateConstraint` in the next migration, then `SET NOT NULL` (PostgreSQL skips the table scan
  when the check is valid) with the state change to `null=False`, and drop the check.
- Write data migrations with `RunPython(forward, reverse)`. Use `apps.get_model("app", "Model")`
  inside them, never the model imported from `models.py`, because the migration must see the schema
  of its own point in history.
- Backfill large tables in batches by primary key range, in a management command outside the schema
  migration, so no transaction holds locks for minutes.
- Give every operation a reverse that restores the previous schema (`reverse_sql`,
  `reverse_code`). Say in the change description when it cannot restore data (a dropped column
  comes back empty).

## Verify

Run `python manage.py makemigrations --check --dry-run`, then run the migrations up, down
(`python manage.py migrate <app> <previous number>`) and up again against a real PostgreSQL in a
container, with rows in the affected tables, and check the rows survive. Then run the tests.
Report what was run and what it showed.
