---
name: logging
description: Write structured log statements and choose levels, messages and attributes so logs are searchable and safe. Use when adding, changing or reviewing log calls in any language, especially Python logging or structlog in Django and background jobs.
---

# Logging

## Each statement

- Get the logger once per module: `logger = logging.getLogger(__name__)`, or
  `structlog.get_logger()` when the project uses structlog.
- Log a constant message and put every variable in attributes. With the standard library:
  `logger.info("board archived", extra={"board_id": str(board.id)})`. With structlog:
  `logger.info("board archived", board_id=str(board.id))`. Never format values into the message
  with f-strings, `%` or `.format()`, because a constant message is what people search and count
  by.
- Messages are short, lowercase and describe what happened: `"payment captured"`, not
  `"Successfully captured the payment!"`.
- Attribute keys are `snake_case` and mean the same thing everywhere: `user_id`, `board_id`,
  `duration_seconds`, `row_count`. Reuse an existing key before creating a new one. Never use a key
  that the standard `LogRecord` already has (`message`, `name`, `args`, `module`), because
  `extra` raises on it.
- Request attributes (request id, user id) come from the project's middleware through context
  variables. Do not pass them by hand into every call.

## Levels

- `error`: an operation failed and someone may need to act. Logged once, where the exception is
  handled, with `logger.exception(...)` inside the `except` block so the traceback is included.
  Never where the exception is raised or re-raised.
- `warning`: something unexpected that the code recovered from, such as a retry that succeeded.
- `info`: state changes worth seeing in production: startup, shutdown, a job run, a business event.
- `debug`: detail for local investigation. Production runs at `info`.

## What never goes into a log

Passwords, tokens, cookies, authorization headers, API keys, session ids, full request or response
bodies, review text and other free-form user content. Log an identifier instead of the value. Give
types that hold secrets a `__repr__` that prints them redacted, or use `pydantic.SecretStr`.

## Not here

The logger's setup (the `LOGGING` setting, JSON in production and text locally, service name,
version and environment attributes, the request id middleware) is done once per project and lives
in the project's settings.
