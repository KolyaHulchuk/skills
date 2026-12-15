---
type: llm
focus: { source: file, path: test_discount.py }
---

PASS if the tests check percent 0 and 100 with expected values written as literals, and check that
-1 and 101 raise `InvalidPercent`.
FAIL if any of these is missing, or an expected value is computed with the same formula as the code.
