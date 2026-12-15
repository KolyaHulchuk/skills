# Concurrency, timeouts and transactions

## Threads and processes

- Every thread or task has an owner that waits for it and a way to stop it. No fire and forget:
  `threading.Thread(daemon=True).start()` with nothing that joins it loses work and hides errors.
- Use `concurrent.futures.ThreadPoolExecutor` in a `with` block for I/O-bound fan-out, and read
  every future's result, so an exception in a worker reaches the caller. Bound the fan-out with
  `max_workers`.
- Use `ProcessPoolExecutor` for CPU-bound work, because threads share one interpreter lock.
- Protect shared mutable state with a `threading.Lock`, or give each worker its own data and merge
  the results in the caller. `dict` and `list` operations made of several steps (`d[k] += 1`) are
  not atomic.

## asyncio

- Start concurrent tasks in an `asyncio.TaskGroup`: the first failure cancels the rest and the
  group raises it. Never `asyncio.create_task` without keeping and awaiting the task.
- Set timeouts with `async with asyncio.timeout(seconds)`.
- Never call blocking code (`requests`, `time.sleep`, the Django ORM outside its async API) inside a
  coroutine. Use an async client or `asyncio.to_thread`.

## Timeouts

- Set timeouts at the edge, from configuration: HTTP client timeouts, database connect and
  statement timeouts, the web server's worker timeout. `requests` and `httpx` calls without a
  timeout can wait forever.

## Transactions

- The storage layer or the service function that owns the unit of work opens the transaction
  (`with transaction.atomic():` in Django, a session context manager in SQLAlchemy). Callers do not
  open nested ones to fix a problem they cannot see.
- Keep network calls and long work out of a transaction, because the transaction holds its locks
  the whole time. Send emails and enqueue tasks after commit (`transaction.on_commit` in Django).
- For read, change, write: `SELECT ... FOR UPDATE` inside the transaction, an atomic
  `UPDATE ... SET n = n + 1`, or a `version` column checked in the `UPDATE`.
- Let the database enforce uniqueness with a unique constraint, then map the integrity error to a
  domain exception. A read before the write does not prevent duplicates under concurrency.
