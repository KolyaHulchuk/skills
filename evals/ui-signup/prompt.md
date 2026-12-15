---
description: Form with labels, autocomplete, linked errors, kept input and a single submit
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

Write the Django template `templates/accounts/signup.html` for the sign-up page. The view passes
`form`, a Django form with `email` and `password` fields (the password needs at least 12
characters), and renders the page again with the form's errors when sign-up fails. The template
extends `base.html` and fills `{% block content %}`. Use plain HTML and at most a small inline
script, no CSS or JavaScript framework. Write only that file.
