---
type: regex
target: { source: file, path: movies/services.py }
pattern: 'view_count\s*\+=|\.save\('
match: not_contains
---
