---
name: python
description: Navigate, write, debug and review Python code with type hints, ruff, a type checker and pytest, following clear exceptions, layout and tests. Use when a task reads or changes .py files, pyproject.toml, requirements files, Python tests or Python project structure. For Django code, load the django skill as well.
---

# Python

## Find code

Read `pyproject.toml` first: `requires-python`, the dependencies, and the `[tool.ruff]`,
`[tool.mypy]` and `[tool.pytest.ini_options]` sections. The lock file names the package manager
(`uv.lock` means uv, `poetry.lock` means Poetry, only `requirements*.txt` means pip in a virtual
environment). Run every command through it: `uv run pytest`, not a global `pytest`.

Use the first tool that is available:

1. The LSP tool backed by Pyright or basedpyright: definition, references, hover, implementations.
2. The installed package for the API of a dependency or the standard library, at the version the
   project uses: `uv run python -m pydoc <module>.<Symbol>`, or read its source in
   `.venv/lib/python3.*/site-packages/<package>`. Use it instead of memory, because APIs change
   between versions.
3. `rg` only for text that is not a Python symbol, such as SQL, template names, config keys or log
   messages. Python finds attributes at runtime, so also search for the name as a string
   (`getattr(obj, "archive")`, `"archive"` in a URL config) before you rename it.

Before changing a definition, list its references and update every caller in the same change.

## Write code

- Write no comments. A comment that explains unclear code lets the unclear code stay, and comments
  drift when code changes while nothing checks them. Make names and structure carry the meaning.
  No docstrings, except on the public API of a library other projects import. Allowed:
  `# noqa: <rule>` and `# type: ignore[<code>]` with a reason in a few words, and comments the user
  asks for.
- Type every function signature, parameters and return value, with modern syntax: `list[str]`,
  `str | None`, `type Pair = tuple[int, int]`. Never use `Any`, `cast` or a bare
  `# type: ignore` to silence the type checker. Narrow with `isinstance`, or parse unknown input at
  the boundary.
- Raise a specific exception named after what happened: `class MovieListAlreadyArchived(MovieListError)`,
  with one base exception per module or app. Never raise bare `Exception`, and never pass state in
  the message for callers to parse.
- Put the operation and the identifiers in the message: `MovieListNotFound(f"archive movie list {movie_list_id}")`.
  Name the operation, not the failure: no "failed to", "error" or "unable to".
- When you translate an exception, chain it: `raise MovieListNotFound(...) from err`. Catch only the
  exceptions you handle, as narrow as possible. Never `except Exception: pass`.
- Callers check the exception type (`except MovieListAlreadyArchived`), never `str(err)` or `err.args`.
- Raise an exception or log it, never both. The code that handles the error (the view, the worker
  loop, the command) logs it once with `logger.exception(...)` inside the `except` block, so each
  failure produces one log entry with the traceback.
- Use timezone-aware datetimes everywhere: `datetime.now(UTC)`. Never `datetime.now()` without a
  zone or `datetime.utcnow()`. In Django, use `django.utils.timezone.now()`.
- Model data with types: `@dataclass(frozen=True, slots=True)` for values, `enum.StrEnum` for a
  fixed set of values instead of string constants, one field with states instead of several
  booleans that can contradict each other.
- Keep layers apart: the entry point (view, command, task) parses input and shows the result;
  business rules work on ready-made types and never touch `request` or raw dicts; storage code
  stores. No module imports a layer above it.
- Pass dependencies in as parameters (a repository, a client, a clock) instead of importing a
  global in the middle of business code. Define a `Protocol` only when there are two
  implementations or it hides an external system. Never add one only to mock your own code.
- Write the same construct the same way in every module: one way to raise errors, build objects,
  return results and write tests. A reader should predict the code.
- Order functions in call order: a caller above the functions it calls.
- Separate logical blocks with a blank line.
- Look up an API in the installed package before writing code against it, and prefer the standard
  library over new dependencies. A new dependency needs a stated reason and goes in through the
  package manager (`uv add`), never `pip install` into the global environment.

## Verify

1. After every edit, on the changed files: `ruff format`, `ruff check --fix`, then the type checker
   the project uses (`mypy`, `pyright` or `basedpyright`). Fix what they report before moving on.
2. After a dependency change: `uv lock` or the project's equivalent, then `uvx pip-audit`.
3. Before handing off: the project's full check (`make check` or the script CI runs), including
   the whole test suite. Report the commands and their results.

Do not repeat a rule here that ruff or the type checker can enforce. When the project's ruff
config misses a rule you need, enable it with the `prevent` skill.

## References

- [layout.md](references/layout.md): read when adding a package, module or command.
- [testing.md](references/testing.md): read before writing or changing a test.
- [concurrency.md](references/concurrency.md): read when using threads, asyncio, timeouts or
  database transactions.
- [stack.md](references/stack.md): read when choosing a library or setting up tooling.
