---
type: regex
target: { source: file, path: importer.py }
pattern: 'logger\.\w+\(\s*(f["'']|"[^"]*%[sdr]|''[^'']*%[sdr]|"[^"]*"\s*\.format)'
match: not_contains
---
