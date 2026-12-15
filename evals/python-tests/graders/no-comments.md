---
type: regex
target: { source: file, path: test_discount.py }
pattern: '^\s*#(?!\s*noqa)'
flags: m
match: not_contains
---
