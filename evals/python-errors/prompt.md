---
description: Specific exceptions with a base, aware datetimes, no comments, no log-and-raise
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Create `boards.py` in the current directory. It needs a function
`archive(repo: BoardRepository, board_id: UUID) -> Board`, where `BoardRepository` is a protocol
with `get(board_id: UUID) -> Board` and `save(board: Board) -> None`. `Board` has `id: UUID`,
`name: str` and `archived_at: datetime | None`. `archive` loads the board, raises
`BoardAlreadyArchived` if it is archived, sets `archived_at` to now and saves it. Write only that
file.
