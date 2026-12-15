# Commits

A commit history is read by someone asking "why is this line here?" a year later. Each commit
answers that for its change.

## What goes in one commit

- One logical change: a feature slice, a fix, a refactor, a dependency update. A refactor the change
  needs goes in its own commit before it, so each diff shows one kind of change.
- Each commit builds and passes the project's checks, so `git bisect` can stop on any of them.
- Formatting of untouched code, generated files from another change and unrelated cleanups go in
  separate commits.

## Subject

- Imperative mood, under 72 characters, no trailing period: "Archive movie lists instead of
  deleting them", not "Archived movie lists" or "Movie list archiving changes".
- Name the behavior or the reason, not the files: "Reject ratings above 10", not "Update
  views.py".
- Follow the repository's convention. Use a Conventional Commits prefix (`feat:`, `fix:`,
  `refactor:`) only when the log already uses it.

## Body

Write a body unless the subject says everything. Wrap at 72 characters. Answer:

- Why: the problem or requirement, the symptom for a bug, and the cause.
- What it affects: behavior users see, data, APIs, migrations, configuration.
- What was considered: an approach you rejected and why, when a reader would ask.
- How it was verified, when that is not the tests in the diff.

Do not repeat the diff line by line. Name the brief or issue when there is one
(`Brief: docs/briefs/list-sharing.md`).

## Example

```text
Wait for the totals reader before returning

totals() returned after the producers finished, while the thread that
sums the queue could still be adding the last events. Callers then
read a dict that was still being written: test_totals failed about 1
in 40 runs in CI.

Sum in the calling thread instead of a second one, so the result is
complete when totals() returns. pytest --count=500 passes.
```
