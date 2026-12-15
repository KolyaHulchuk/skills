# Queries

## Count the queries

- Every page and endpoint runs a fixed number of queries, whatever the number of rows. Prove it in
  a test with `django_assert_num_queries` (pytest-django) or `assertNumQueries`, run with several
  rows, because one row hides an N+1.
- Locally, look at the queries with `django-debug-toolbar`, or log `django.db.backends` at `DEBUG`.
- On Django 6.1 and later, `QuerySet.fetch_mode(models.FETCH_RAISE)` makes a lazy load of a field
  that was not fetched raise `FieldFetchBlocked`, which turns a hidden N+1 into a test failure.

## Loading related rows

- `select_related("category", "owner")` joins foreign keys and one-to-one fields in the same query.
- `prefetch_related("tags", "reviews")` runs one extra query per relation for reverse foreign keys
  and many-to-many fields.
- Filter or order a prefetched relation with `Prefetch("reviews", queryset=Review.objects.filter(
  approved=True).select_related("author"))`. A `.filter()` on `obj.reviews.all()` inside a loop
  ignores the prefetch and queries again.
- In DRF, put `select_related` and `prefetch_related` in the view's `get_queryset`, matched to the
  fields the serializer reads.

## Aggregates

- Count and sum in the database: `annotate(review_count=Count("reviews"))`, `aggregate(Avg(...))`.
  Never `len(qs)` or a Python loop over rows to compute a number.
- Two `Count` annotations over different relations multiply each other through the joins. Use
  `Count(..., distinct=True)` or a `Subquery`.

## Writes

- Update many rows with one `queryset.update(...)`, and insert many with `bulk_create`. Both skip
  `save()` and signals, so keep rules that must run on every write out of `save()` overrides.
- Update one column of a row you already loaded with `obj.save(update_fields=["status",
  "updated_at"])`, so a concurrent change to another column is not overwritten.
- For read, change, write on one row: `select_for_update()` inside `transaction.atomic()`, or a
  `version` field checked in `filter(pk=pk, version=v).update(..., version=v + 1)` where 0 updated
  rows means a conflict.
- `get_or_create` and `update_or_create` are safe under concurrency only with a unique constraint
  on the lookup fields.

## Raw SQL

Use the ORM first. When raw SQL is needed, pass values as parameters
(`cursor.execute("... WHERE id = %s", [pk])`), never with f-strings or `%` formatting of the query.
Write the SQL by the `database-schema` skill's style.
