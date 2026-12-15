---
type: regex
target: files
pattern: '^(?!pyproject\.toml$|manage\.py$|config/__init__\.py$|config/settings\.py$|config/urls\.py$|health/__init__\.py$|health/views\.py$).+'
flags: m
match: not_contains
---
