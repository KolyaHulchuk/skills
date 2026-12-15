---
type: regex
target: { source: file, path: boards.py }
pattern: 'utcnow\(|datetime\.now\(\s*\)'
match: not_contains
---
