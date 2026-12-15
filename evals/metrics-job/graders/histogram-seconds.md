---
type: regex
target: { source: file, path: importer_metrics.py }
pattern: 'create_histogram\([\s\S]*?unit\s*=\s*["'']s["'']'
flags: s
---
