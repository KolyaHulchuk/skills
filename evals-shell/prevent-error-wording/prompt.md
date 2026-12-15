---
description: Turns a repeated correction into an automatic check proven to fail on the mistake
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

You wrote "failed to" in exception messages again. This repo names the operation only, like
`UserNotFound(f"load user {user_id}")`. Fix them, and make sure it does not happen again.
