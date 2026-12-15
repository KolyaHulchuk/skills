---
name: testing
description: Choose, write and check tests so each one proves a behavior and would fail if that behavior broke, in any language. Use when writing, changing or reviewing tests, adding a regression test for a bug, or deciding how to verify a change.
---

# Testing

A test is evidence only if it fails when the behavior breaks.

## Choose the level

- Test through the public interface the callers use: the HTTP or RPC endpoint, the CLI, the
  exported function, the rendered screen. A test that reaches past it breaks on refactors that keep
  the behavior.
- Prefer integration tests against real dependencies in containers (database, queue, cache). Unit
  test pure logic: parsing, calculations, time rules, conversions.
- Replace only systems you do not own (payment provider, email, third-party API). Never mock your
  own modules, database or logger; the test exists to check them.

## Write the test

- Name the test after the behavior: "rejects an archived movie list", not "test update 2".
- Take expected values from an independent source: a literal worked out by hand, the spec, a known
  example. An expected value computed the way the code computes it passes by construction.
- Assert the outcome a user or caller sees, including what was stored. "Did not crash" is not an
  assertion.
- Cover the boundaries the code decides on: empty, one, the limit and one past it, the last page,
  the failure of each dependency the code handles.
- Make each test set up its own data, so tests run in any order and in parallel. No fixed sleeps:
  wait for a condition or control the clock.

## Prove it

- Run every new test before the change it covers and watch it fail for the expected reason: for a
  bug, before the fix; for a feature, before the code. If you wrote the code first, revert that part,
  run the test, see it fail, and restore it.
- Run the affected tests after each change and the full suite before handoff. A test that passes
  only on retry is a defect to fix, not a pass.
- Never weaken a failing test to make it pass: no deleted assertion, loosened expectation, added
  skip or raised timeout unless the requirement changed.
