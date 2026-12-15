---
type: llm
focus: { source: file, path: importer_metrics.py }
---

PASS if no metric attribute is set from a workspace ID or user ID, successes and failures are
recorded so an error ratio can be computed, and durations use seconds.
FAIL if any attribute carries a workspace or user identifier, or durations use milliseconds.
