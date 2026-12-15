# Default stack

Use these unless the project already chose otherwise. Check the installed version in the lock file
and read its API from the installed package.

| Need                               | Library or tool                                              |
| ---------------------------------- | ------------------------------------------------------------ |
| Package and environment management | `uv`                                                         |
| Formatting and linting             | `ruff`                                                       |
| Type checking                      | `mypy` (with `django-stubs` for Django) or `basedpyright`    |
| Web framework                      | Django, see the `django` skill                               |
| Settings from the environment      | `pydantic-settings`, or `django-environ` in Django           |
| Validation of external data        | `pydantic` outside Django; forms or serializers in Django    |
| HTTP client                        | `httpx` with explicit timeouts                               |
| PostgreSQL driver                  | `psycopg` 3                                                  |
| Cache and queues                   | `redis`                                                      |
| Background jobs                    | Celery, or Django's tasks framework when it fits             |
| Logging                            | standard `logging` with a JSON formatter, or `structlog`     |
| Identifiers                        | `uuid.uuid7()` (Python 3.14+) or `uuid_utils.uuid7()` before |
| Tests                              | `pytest`, `pytest-django`, `pytest-randomly`, `pytest-xdist` |
| Test data                          | `factory_boy`                                                |
| Containers in tests                | `docker compose` services or `testcontainers`                |
| HTTP fakes of third-party services | `respx` for httpx, `responses` for requests                  |
| Time in tests                      | `time-machine`                                               |
| Dependency vulnerabilities         | `pip-audit`                                                  |

## Ruff

Start from this rule set in `pyproject.toml` and add rules with the `prevent` skill when a mistake
recurs:

```toml
[tool.ruff.lint]
select = [
  "E",
  "F",
  "W",
  "I",
  "N",
  "UP",
  "B",
  "A",
  "C4",
  "SIM",
  "RET",
  "PT",
  "DTZ",
  "S",
  "G",
  "LOG",
  "T20",
  "ERA",
  "PL",
  "RUF",
  "DJ",
]
```

`DTZ` rejects naive datetimes, `G` and `LOG` reject formatted log messages, `T20` rejects `print`,
`ERA` rejects commented-out code, `DJ` covers Django model and form mistakes, `S` covers common
security mistakes.

Pin the tools the project runs (ruff, mypy) as development dependencies in `pyproject.toml`, not as
global installs.
