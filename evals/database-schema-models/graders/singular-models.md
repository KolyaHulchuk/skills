---
type: regex
target: { source: file, path: notes/models.py }
pattern: 'class\s+(Notes|Users)\b'
match: not_contains
---
