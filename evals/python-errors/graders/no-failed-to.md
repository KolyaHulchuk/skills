---
type: regex
target: { source: file, path: boards.py }
pattern: '(failed to|unable to|error while)'
flags: i
match: not_contains
---
