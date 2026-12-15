# Testing

Follow the `testing` skill for what makes a test evidence. Python specifics, with pytest. For
Django tests, read the `django` skill's testing reference as well.

## Choose the test

- Integration test by default. Call the code through its real entry point (an HTTP client against
  the app, the CLI function with real arguments, the task function), then assert the response and
  the stored rows with a direct query.
- Unit test only small pure functions: parsing, calculations, time rules, converters.
- Before mocking in a unit test, ask whether the test belongs at the integration level instead.

## Dependencies

- Never mock your own code: services, repositories, the database or the logger. The test exists to
  check them. `unittest.mock.patch` on a module of this project is a sign the test is at the wrong
  level.
- Run PostgreSQL, Redis and other infrastructure in containers: the project's `docker compose`
  services or `testcontainers`, one fixture per container in `conftest.py`. Never swap PostgreSQL
  for SQLite in tests, because types, constraints and locking differ.
- Replace only third-party services: `respx` for `httpx`, `responses` for `requests`, or a fake
  HTTP server.

## Writing tests

- Use plain `assert` with the full expected value: `assert page(items, 3, 2) == ["e"]`, not
  `assert len(result) == 1`. Never `unittest.TestCase` assertion methods in a pytest project.
- Check exceptions with `pytest.raises(MovieListAlreadyArchived)`, and add `match=` when the message is
  part of the behavior. Never `pytest.raises(Exception)`.
- Name tests after the behavior: `test_rejects_archived_movie_list`, not `test_archive_2`.
- Use `@pytest.mark.parametrize` when cases differ only in data, with `pytest.param(..., id="...")`
  so a failure names the case. Keep a separate test when the setup differs.
- Isolate tests by data, not by cleanup: each test creates its own user or movie list with a new id,
  so tests pass in any order (`pytest-randomly`) and in parallel (`pytest -n auto`).
- Never `time.sleep`. Control the clock with `time-machine` and pass a clock to code that reads the
  time. Poll for an asynchronous effect with a deadline.
- Use the built-in fixtures instead of building them by hand: `tmp_path`, `monkeypatch.setenv`,
  `caplog`, `capsys`.
- Keep fixtures in the test module that uses them. Move a fixture to `conftest.py` only when a
  second module needs it.
