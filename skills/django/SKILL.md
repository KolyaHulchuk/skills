---
name: django
description: Write, debug and review Django code (models, querysets, views, forms, serializers, templates, settings, admin and tests) so it stays thin at the edges, fast in the database and safe for other users' data. Use when a task reads or changes a Django project, an app's models.py, views.py, urls.py, forms.py, serializers.py, admin.py, templates, settings or Django tests. Load the python skill as well.
---

# Django

Python rules come from the `python` skill, table design from `database-schema`, schema changes on a
live database from `migrations`. This skill covers how Django code is shaped.

## Before editing

- Read the Django version in the lock file and use the documentation for that version
  (`https://docs.djangoproject.com/en/<major.minor>/`). APIs and defaults change between releases.
- Find the settings module (`DJANGO_SETTINGS_MODULE` in `manage.py`, `pyproject.toml` or the
  environment), `INSTALLED_APPS`, the root URL config and `AUTH_USER_MODEL`.
- Run `python manage.py check` once to see the project's state before your change.

## Where code goes

- One app per domain area that owns its tables: `movies`, `lists`, `users`. Never `core`,
  `common` or `main` as a place for everything.
- Views, serializers and management commands parse input and render output. They call one function
  that does the work and contain no business rules.
- A rule about one row lives in a model method (`movie_list.archive(now)`). An operation that touches
  several models, sends something or calls an external service lives in a function in the app's
  `services.py`, with typed parameters and no `request`.
- Reusable read queries live on a custom `QuerySet` (`MovieList.objects.active().for_owner(user)`), so
  every view filters the same way.
- Never put business logic in signals. A signal hides the call from the code that triggers it; call
  the function directly. Signals are for reacting to models you do not own.
- Settings are read only in the settings module, from the environment. Code reads
  `django.conf.settings`, never `os.environ`.

## Data access

- Scope every query to what the user may see, in the query itself:
  `get_object_or_404(MovieList, pk=pk, owner=request.user)`, not a fetch by `pk` followed by a check.
  Lists, counts, exports and background jobs apply the same filter as single reads.
- Load related rows in the same query as the rows that use them: `select_related` for a foreign key
  or one-to-one, `prefetch_related` for reverse foreign keys and many-to-many. A loop or a template
  that touches `obj.related` without them makes one query per row.
- Change counters and other values that concurrent requests update with `F()` in the database:
  `Movie.objects.filter(pk=pk).update(view_count=F("view_count") + 1)`. Never read, add and save.
- Wrap writes that must succeed together in `transaction.atomic()`. Lock rows you read before
  changing with `select_for_update()` inside it.
- Enforce uniqueness with a `UniqueConstraint` and catch `IntegrityError` at the write. A check with
  `.exists()` before `.create()` does not stop two concurrent requests.
- Send emails, enqueue tasks and call external services after commit:
  `transaction.on_commit(lambda: send_welcome_email.delay(user.pk))`.
- Use `.exists()` to test presence, `.count()` only when you need the number, `.only()` or
  `.values()` when a query needs a few columns of a wide table, and `.iterator()` for large exports.

Read [queries.md](references/queries.md) before writing a query that joins, aggregates or runs in a
loop.

## Views, forms and serializers

- Validate every input with a form or a DRF serializer at the edge, then pass `cleaned_data` or
  `validated_data` on. Never read `request.POST[...]` or `request.data[...]` into business code.
- Require login and permissions explicitly on every view: `login_required`, `LoginRequiredMixin`,
  `PermissionRequiredMixin` or DRF `permission_classes`. A view without them is public.
- A request that changes data is a `POST` (or `PUT`, `PATCH`, `DELETE` in an API), protected by
  CSRF, and redirects after success. Never `csrf_exempt` to make a form work.
- Return the status that matches the result: 404 for a row the user may not see, 403 for an action
  they may not take, 400 for invalid input with the form errors.
- Build URLs with `reverse` and `{% url %}`, never by joining strings.

## Templates and output

- Keep autoescaping on. Never `|safe`, `mark_safe` or `{% autoescape off %}` on anything a user
  typed.
- Templates show data and contain no queries in disguise: pass what they need from the view, with
  related rows already loaded.

## Migrations

- Generate migrations with `python manage.py makemigrations <app> --name <what_changed>` and read
  the result. Edit a generated migration only to add operations Django cannot generate (`RunPython`,
  `RunSQL`, `SeparateDatabaseAndState`).
- Follow the `migrations` skill for any change to a table that already holds data.

## Verify

1. After model changes: `python manage.py makemigrations --check --dry-run` shows no missing
   migration, and `python manage.py sqlmigrate <app> <number>` shows the SQL you expect.
2. After every change: `python manage.py check`, the python skill's format, lint and type check, and
   the affected tests.
3. Before handing off: the project's full check and test suite. Before a deploy:
   `python manage.py check --deploy` with production settings.

## References

- [queries.md](references/queries.md): read before writing a query that joins, aggregates, runs in
  a loop or updates many rows.
- [testing.md](references/testing.md): read before writing or changing a Django test.
