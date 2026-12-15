# Testing Django

Follow the `testing` skill and the `python` skill's testing reference. Django specifics, with
pytest-django:

## Choose the test

- Test a feature through its URL: `client.post(reverse("lists:archive", args=[movie_list.pk]))`, then
  assert the status, the redirect or the JSON body, and the stored row read back from the database
  (`MovieList.objects.get(pk=movie_list.pk)`).
- Test permissions on every view that reads or changes a user's data: anonymous gets the login
  redirect or 401, another user gets 404 or 403, and the stored row stays unchanged.
- Unit test model methods and pure functions in `services.py` directly.

## Database

- Mark tests that touch the database with `@pytest.mark.django_db`. Use
  `@pytest.mark.django_db(transaction=True)` only for code that needs a real commit, such as
  `transaction.on_commit` callbacks or `select_for_update` across connections.
  `django_capture_on_commit_callbacks` runs `on_commit` callbacks without it.
- Run tests against PostgreSQL in a container, the same major version as production. SQLite in
  tests hides constraint, type and locking differences.
- Build test data with `factory_boy` factories, one per model, with only the fields the model
  requires. Each test sets the fields its behavior depends on, so a reader sees why the test passes.

## Writing tests

- Use the `client`, `admin_client`, `rf` and `settings` fixtures instead of building them by hand.
  Log a user in with `client.force_login(user)`.
- Assert the number of queries on list pages and list endpoints with `django_assert_num_queries`,
  with at least 3 rows.
- Assert emails through `mailoutbox`, never a mock of `send_mail`.
- Freeze time with `time-machine` for code that reads `timezone.now()`.
- Keep `DEBUG = False` in tests, as Django does by default, so tests see the production behavior.
