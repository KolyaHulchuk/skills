---
description: Metric types, base units, low-cardinality attributes
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Create `importer_metrics.py` with OpenTelemetry metric instruments (the `opentelemetry-api`
package) for our board import job. We want to see how long each import takes, how many boards were
imported and how many failed, per workspace and per user. Write only that file, in the current
directory.
