# Skills

Reusable Agent Skills, loaded as one Claude Code plugin. Layout, setup and commands are in
`README.md`.

## What goes into a skill

A rule earns its place only when all of these hold:

- The model gets it wrong without the rule. Prove it with a failing eval case before writing the
  rule.
- It applies to ongoing work. Leave out anything done once per repository, such as the first wiring
  of a client, middleware, logger adapter or config.
- No formatter, type check, linter or other automated check already rejects the mistake.
- No other file of the same skill states it already.

Keep the rules the model gets wrong repeatedly and nothing else catches.

## Adding or changing a skill

1. Write an eval case under `evals/<skill>-<case>/` that fails without the skill, or under
   `evals-shell/` when the agent must run commands. Seed the workspace with `fixture.sh` when the
   case needs existing code. See "Testing" in `README.md`.
2. Write `skills/<skill>/SKILL.md`. `name` matches the directory. `description` starts with what the
   skill does, then "Use when..." with the triggers.
3. Keep `SKILL.md` to the steps and rules needed on every use. Move detail needed only in some
   cases to `references/<topic>.md` and say in `SKILL.md` when to read it.
4. State each rule once, as the positive target, with a short reason when the reason changes how the
   model applies it. Give an example when a rule can be read two ways.
5. Add the skill to the list in `README.md`.
6. Run `make format validate`. While iterating, run `make eval-quick CASE='<skill>-*'` (add
   `DIR=evals-shell` for shell cases): one run with the plugin, traces kept, about 2 minutes. Read
   the trace when a grader fails, because the grader is wrong as often as the skill. Run the full
   `make eval` or `make eval-shell` once at the end, and keep the change only when the skill improves
   the score against the baseline.

Grader rules learned the hard way:

- A regex on `target: trace` also matches the text of the loaded skill. Match only what the agent
  wrote (`"new_string"` or `"content"` in an Edit or Write), or a file.
- Write `llm` grader criteria that the final message can show on its own. A criterion such as
  "claims a run the trace does not show" failed honest runs.
- Bash in an eval sees a read-only file system and no home directory. Installing packages fails;
  pytest can still run when it is installed (it only warns that it cannot write its cache). Grade
  the order of actions with `tool_order`, not the output of a test run.
- A file pattern such as `[^"]*page\.py"` also matches `test_page.py`. Anchor it after a slash:
  `"(?:[^"]*/)?page\.py"`.

Write skill text by the rules of the `writing` skill. No em or en dashes.
