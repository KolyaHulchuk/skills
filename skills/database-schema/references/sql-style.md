# SQL style

Applies to `RunSQL` in migrations, raw queries (`cursor.execute`, `Model.objects.raw`) and plain
SQL files.

- Keywords, types and functions are uppercase.
- Queries list their columns explicitly; never `SELECT *`.
- Values are always parameters: `%s` or `%(name)s` with the values passed separately. Never put a
  value into the SQL string with an f-string, `%` or `+`.
- A clause with one item keeps it on the same line as the keyword.
- A clause with two or more items puts every item on its own line, indented by two spaces. This
  applies to column lists, `VALUES`, `SET` assignments and `RETURNING`.
- `WHERE` keeps its first condition on its line; every further condition starts a new line with
  `AND` or `OR`, indented by two spaces.

```sql
SELECT id
FROM boards_board
WHERE id = %(id)s;

SELECT
  id,
  workspace_id,
  name
FROM boards_board
WHERE workspace_id = %(workspace_id)s
  AND id = %(id)s;

UPDATE boards_board
SET
  name = %(name)s,
  version = version + 1
WHERE workspace_id = %(workspace_id)s
  AND id = %(id)s
  AND version = %(version)s
RETURNING
  id,
  version;
```

Table definitions in `RunSQL` align column definitions in columns:

```sql
CREATE TABLE boards_board (
    id           UUID        PRIMARY KEY,
    workspace_id UUID        NOT NULL REFERENCES workspaces_workspace (id),
    name         VARCHAR(80) NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL,
    updated_at   TIMESTAMPTZ NOT NULL
);
```
