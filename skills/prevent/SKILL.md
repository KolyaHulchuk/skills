---
name: prevent
description: Turn a mistake that happened, or keeps happening, into the cheapest automatic check that makes it impossible, and prove the check catches it. Use when the user corrects the agent, a reviewer or QA finds a defect that could recur, a bug is fixed, or the user says "make sure this never happens again".
---

# Prevent

A rule in a document depends on someone reading it. A type, a lint rule or a test runs every time.
Fix the instance, then make the class of mistake fail a check.

## Pick the cheapest layer that catches it

Try each in order and stop at the first that works:

1. Structure: change the code so the mistake cannot be written. One function that every caller
   uses instead of copies, a constructor that validates, a module that owns the only access.
2. Types: a `NewType`, an enum, a dataclass with required fields or a `Literal` that the type
   checker enforces.
3. Lint rule: enable an existing `ruff` rule, ban an import or call with ruff's
   `flake8-tidy-imports` `banned-api` setting, or write a `semgrep` or `ast-grep` pattern (an
   `oxlint`/ESLint rule for front-end code). Its message names the fix: "Name the operation, not
   the failure: no \"failed to\"."
4. Test: a test of the behavior, or an architecture test that checks imports, names or file layout.
5. Script: a check in the project's check target when no tool above fits.
6. Text: a line in the project's agent instructions or skill, only when nothing above can express
   it.

## Prove it

- Run the new check against the code with the mistake, or reintroduce the mistake in a scratch copy,
  and watch it fail with a message that names the fix.
- Fix every existing instance it reports, then run it again and watch it pass.
- Wire it into the command the project already runs on every change (`make check`, CI), so it runs without anyone remembering it.

## Report

Name the mistake, the layer chosen and why a cheaper one did not fit, the failing and passing runs,
and the instances fixed.
