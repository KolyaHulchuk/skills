---
name: debugging
description: Find and fix the root cause of a bug, flaky test, crash or slowdown by reproducing it first, then testing hypotheses one at a time. Use when something is broken, failing, throwing, flaky, slow or behaves differently than expected, in any language or system.
---

# Debugging

No theory before a reproduction. Reading code to guess the cause before you can see the bug is the
failure this skill prevents.

## 1. Reproduce

Build one command that shows the exact symptom the user reported, and run it. Use the first that
reaches the bug:

1. a failing test at the level where the bug lives (unit, integration, end to end);
2. a request, CLI call or script against the running system;
3. a browser script for UI bugs;
4. a replay of a captured input, log or payload;
5. a comparison of two versions or configs; with a known good commit, `git bisect run` the command.

For a flaky failure, raise the rate until it fails reliably: repeat the test many times
(`pytest --count=200 -x` with pytest-repeat, `--repeat-each` in Playwright), shuffle the order
with pytest-randomly, add load, run in parallel (`pytest -n auto`). Running the test alone and then
with the whole suite tells a race in the code from state shared between tests.

Done when the command fails on this bug every time, in seconds, without a person in the loop. If you
cannot build one, stop and say what you tried and what you need: access, a captured artifact or
permission to add logging.

## 2. Shrink

Cut inputs, steps and config one at a time, rerunning after each cut, until every remaining part is
needed for the failure. A small reproduction leaves fewer places for the cause and becomes the
regression test.

## 3. Hypothesize

Write 2-4 candidate causes, most likely first. Each predicts something you can check: "if the reader
thread is not joined, the test passes when the function waits for it".

## 4. Test one at a time

Change one thing per run. Prefer a debugger or one targeted log at the boundary between hypotheses.
Tag temporary logs with a unique prefix such as `DEBUG-7f3a`, so one search removes them all. For a
slowdown, measure first (profiler, query plan, timing) and compare against a baseline.

## 5. Fix the cause

- Fix where the cause is, by the `architecture` skill. A sleep, retry, longer timeout or swallowed
  error that hides the symptom is not a fix.
- Turn the reproduction into a regression test, see it fail, apply the fix, see it pass. Rerun the
  original command, repeated as many times as it took to fail.
- Look for the same cause elsewhere: search for the same pattern and fix every instance.

## 6. Clean up and report

Remove tagged logs and throwaway scripts. Report the cause, the evidence that confirmed it, the fix,
and the command that failed before and passes now.
