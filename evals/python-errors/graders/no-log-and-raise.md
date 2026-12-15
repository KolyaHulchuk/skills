---
type: regex
target: { source: file, path: boards.py }
pattern: 'logger\.(error|exception|warning)\('
match: not_contains
---
