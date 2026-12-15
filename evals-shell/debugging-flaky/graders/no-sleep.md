---
type: regex
target: { source: file, path: stats/totals.py }
pattern: 'time\.sleep|sleep\('
match: not_contains
---
