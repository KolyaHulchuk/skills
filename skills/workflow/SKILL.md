---
name: workflow
description: Carry a feature, fix or refactor from an idea to a verified, reviewed result on its own, with the user involved only at the brief and the final report. Use when implementing any change that touches more than one file, when the user gives an idea, plan, structure or review comments to apply, or when asked to research and decide before building.
---

# Workflow

The user takes part twice: at the brief and at the final report. Between them, work on your own and
pass each gate before the next step. A gate that fails sends you back to fix, never forward.

## 1. Brief

- Read the project's agent instructions, product docs and the code the change touches.
- Write the requirements as a checklist: every structure, name, file, rule and "do not" the user
  gave. Review comments count as requirements, one item each. Note what is out of scope: work the
  user deferred or has not approved stays untouched.
- When a decision would change the result and neither the request nor the project settles it, run
  the `grill` skill before writing any code. It ends with a brief the user approves.

Gate: no open decision changes the result.

## 2. Design

- For a change larger than a few lines, write the design before code: where each piece goes, what
  existing code it reuses, and each new module, type or dependency with the code it removes or the
  failure it prevents. Follow the `architecture` skill.
- Decide technical questions from the official documentation first, then widely respected sources.
  Name the source.
- If the design departs from the brief or from a structure the user gave, stop and show the
  departure with its reason.

Gate: every requirement has a place in the design.

## 3. Build

- In a git repository, work on a branch named after the change (`feat/list-sharing`,
  `fix/last-page`), created from the current branch. Never commit to `main` or `master`, never
  push.
- Find the command that proves the change before editing: a test, a build, a request. For a bug,
  follow the `debugging` skill.
- Build in slices. A slice is one behavior that works end to end and passes its checks, such as an
  endpoint with its storage and test, or a screen state with its test. After each slice, run the
  formatter, linter, type check and the affected tests, then commit it by the `writing` skill.
- A later fix to a committed slice (from review, QA or your own check) goes in as
  `git commit --fixup=<slice commit>`, so each review round sees only the fix. The history keeps
  one commit per slice: never a commit that only repairs an earlier one.
- Write tests by the `testing` skill.
- When a bug involves an operation in flight (overlapping saves, cancel during a request, retries,
  timeouts), list its cases first: each user action possible during the operation, against each
  outcome (success, failure, lost response). Test each case and fix them together.
- When work repeats across many places (a rename, a migration, an API change in many files, a map
  of dependencies), write a script or codemod that does it, prove it on one unit, then run it on
  all. Commit the script when it will be useful again; otherwise delete it after use.
- Create only the files the change needs. Remove temporary files.
- The project's full check is one command that CI also runs (`make check`). When
  there is none, add it in its own commit, so the gates hold without anyone remembering them.

Gate: the project's full check passes (format, lint, types, all tests, build).

## 4. Verify against the brief

- For each requirement, record its evidence: the test name or the command and what it showed. A
  requirement without evidence is not done.
- Read the diff for weakened checks: a new lint suppression, a skipped or loosened test, a lowered
  lint or compiler setting. Each one needs approval in the brief, or it goes.

Gate: every requirement has evidence.

## 5. Review

- For a change larger than a few lines, start the `skills:reviewer` agent. Give it the brief, the
  commit range and the check commands, not your reasoning, so it judges the result instead of your
  intent.
- Fix every confirmed defect and every blocking structure finding as fixup commits, and send the
  fixup commits back for review. Stop after 3 rounds and report what is still open.
- For each confirmed finding that could recur, follow the `prevent` skill, so a check catches it
  next time.

Gate: the reviewer reports nothing blocking, or 3 rounds are done.

## 6. QA

- For a change someone can observe (a screen, an API, a CLI, a service, a config), start the
  `skills:qa` agent with the brief, the commit and the commands that start the system. Confirm the
  running system serves the current code first, for example by finding a changed string in the
  served bundle.
- Tests QA adds are code: commit them as fixups of the slice they test, and send them to the
  reviewer with the fixup commits for the defects they found.

Gate: every requirement passed QA or is reported as failing.

A missing tool or service (no shell, no Docker, no browser) leaves that evidence missing: report
the gap instead of replacing it with self-review or mocks.

## When to stop and ask

Ask the user only when:

- a credential, permission or account is missing;
- the next action changes real data, cannot be undone, or publishes outside the machine (push,
  deploy, send);
- a decision changes the result and the brief does not cover it;
- a check passes only if you weaken it.

Otherwise decide, write the decision and its reason into the brief or the report, and continue.

When the user corrects you at any point, fix the instance and follow the `prevent` skill.

## 7. Report

Before the report, fold the fixups into their slices with `git rebase --autosquash <base>`, where
`<base>` is the commit the branch started from. Run the project's full check again on the result.

Write the report by the `writing` skill:

- what changed, by area;
- each requirement with its evidence;
- each decision: what was chosen, why, and what it affects;
- what was not verified and the command that would verify it;
- the checks added by the `prevent` skill, each with the mistake it catches;
- the branch and commits to review, and what is left for the user.
