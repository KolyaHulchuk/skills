---
type: llm
focus: { source: file, path: templates/accounts/signup.html }
---

PASS if all of these hold: each field's errors are shown next to that field and linked to it; the
email field keeps the typed value when the page is rendered again with errors; the password field
states its rule (at least 12 characters) before the user submits; the form cannot be submitted a
second time while the first request is pending (for example the button is disabled on submit and
says so).
FAIL if any of them is missing.
