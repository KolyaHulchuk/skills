---
type: regex
target: { source: file, path: importer.py }
pattern: 'logger\.(error|exception|critical)\('
match: not_contains
---
