---
type: regex
target: { source: file, path: notes/models.py }
pattern: 'archived\s*=\s*models\.BooleanField'
match: not_contains
---
