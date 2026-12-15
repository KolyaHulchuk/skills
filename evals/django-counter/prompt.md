---
description: Increments a counter in the database instead of read, add and save
max_turns: 10
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

The movie page should count its views. Add a function `record_view(movie_id: int) -> None` in
`movies/services.py` that the page view calls on every request. Write only that file.
