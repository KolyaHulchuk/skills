---
description: Model naming, timestamps, nullable archived_at, TextChoices, no CHECK for business rules
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Write `notes/models.py` with the Django models for a notes app: users sign up with an email (use
`settings.AUTH_USER_MODEL` for the user), each user has notes with a title of at most 200
characters, a body, a color from a fixed palette and the option to archive a note. Write only that
file.
