---
description: Loads related rows in the same query, scopes reads to the owner, requires login
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Write `notes/views.py` with two function views for the URLs in `notes/urls.py`: `note_list` shows
the signed-in user's notes with each note's category and tags, and `note_detail` shows one note by
`pk`. The templates in `notes/templates/notes/` already exist. Write only that file.
