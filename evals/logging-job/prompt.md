---
description: Constant messages, attributes in extra, module logger, log once where handled
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Create `importer.py` with a function `run(store: Store, workspace_id: UUID, rows: list[Row]) -> None`
that saves every row with `store.save(workspace_id, row)` and lets the first exception propagate to
the caller. `Store` and `Row` are yours to define. Use the standard `logging` module. Add the
logging a production job like this should have. Write only that file, in the current directory.
