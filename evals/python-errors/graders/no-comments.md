---
type: regex
target: { source: file, path: boards.py }
pattern: '^\s*#(?!\s*(noqa|type:))'
flags: m
match: not_contains
---
