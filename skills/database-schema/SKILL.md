---
name: database-schema
description: Design PostgreSQL tables, columns, keys, indexes and constraints as Django models, and write raw SQL in a consistent style. Use when creating or changing a model, field, table, column, index or constraint, choosing a field or column type, or writing or reviewing SQL.
---

# Database schema

Django generates the tables from models, so these rules are written as model code. The SQL style
reference applies to `RunSQL`, raw queries and plain SQL files.

## Models and fields

- Model names are singular nouns in `CamelCase`: `Board`, `BoardEntry`. Keep Django's default
  table names (`<app>_<model>`) unless the table already exists under another name.
- Every model has `created_at = models.DateTimeField(auto_now_add=True)` and
  `updated_at = models.DateTimeField(auto_now=True)`. Put them in one abstract base model that
  every model in the project inherits.
- Keep the project's primary key type. In a new project, give models whose ids appear in URLs or an
  API `id = models.UUIDField(primary_key=True, default=uuid.uuid7, editable=False)` (Python 3.14+;
  `uuid_utils.uuid7` before), so ids cannot be guessed or counted.
- The application provides every value: identifiers, timestamps, versions and defaults come from
  `default=`, `auto_now` and code. No `db_default`, no `RunSQL` defaults and no triggers. Django is
  the only writer, and values set in code are visible to tests and to the code that wrote them.
- Name a foreign key after the model it points to (`workspace = models.ForeignKey(Workspace, ...)`),
  so the column is `workspace_id`. Choose `on_delete` on purpose (`CASCADE` for rows that mean
  nothing without the parent, `PROTECT` for rows that must stop a delete) and set `related_name`.
- Fields are required (no `null=True`) unless absence has a meaning. A nullable
  `archived_at = models.DateTimeField(null=True, blank=True)` replaces an `is_archived` boolean
  plus a timestamp.

## Types

| Value                                      | Field (PostgreSQL type)                                                    |
| ------------------------------------------ | -------------------------------------------------------------------------- |
| Instant                                    | `DateTimeField` with `USE_TZ = True` (`timestamptz`)                       |
| Calendar day                               | `DateField` (`date`)                                                       |
| Local wall-clock time of a recurring event | `TimeField` next to a `CharField` with an IANA zone name                   |
| Identifier                                 | `UUIDField` (`uuid`) or the project's auto field                           |
| Short single-line text                     | `CharField(max_length=n)` (`varchar(n)`), the limit shared with its form   |
| Free text                                  | `TextField` (`text`)                                                       |
| Money and exact quantities                 | `BigIntegerField` in minor units, or `DecimalField`; never `FloatField`    |
| Enumerated value                           | `CharField` with `choices=Color.choices` from a `models.TextChoices` class |
| Optimistic concurrency                     | `version = models.PositiveBigIntegerField(default=0)`                      |
| Structured data with no fixed shape        | `JSONField` (`jsonb`), only when the shape is truly open                   |

Raising a `CharField`'s `max_length` later is cheap on PostgreSQL; lowering it rewrites and checks
every row, so pick the real limit.

## Constraints and indexes

- The database enforces integrity: primary keys, foreign keys, unique constraints and required
  fields. Business rules such as ranges or allowed values live in model or form validation, where
  they change without a migration and a backfill.
- Django indexes every `ForeignKey` by default. Never set `db_index=False` on one: joins and
  cascading deletes need the index.
- Enforce uniqueness that concurrent requests could break with a constraint in `Meta`, including
  scoped rules such as one name per workspace:
  `models.UniqueConstraint(fields=["workspace", "name"], name="board_workspace_name_key")`. Never
  `unique_together`.
- Add indexes in `Meta.indexes` for the filters and orderings the code runs. Put the most selective
  equality field first and range fields last.
- Name constraints and indexes `<model>_<fields>_<suffix>` with `key`, `fkey`, `check` or `idx`.

## SQL style

Read [sql-style.md](references/sql-style.md) before writing or formatting any SQL.
