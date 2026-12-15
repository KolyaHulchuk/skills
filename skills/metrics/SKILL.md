---
name: metrics
description: Name, type and label application metrics with OpenTelemetry semantic conventions and Prometheus naming, in Python with the OpenTelemetry API or prometheus_client. Use when adding, changing or reviewing counters, histograms or gauges, or when deciding what to instrument.
---

# Metrics

## What to measure

- For every request path and job: rate, errors and duration (RED). For every pool or queue:
  utilization, saturation and errors (USE).
- A business event that matters for decisions gets a counter, such as `moviehub.movie_list.created`.
- Before adding a custom metric, check whether the instrumentation library already exports it
  (`opentelemetry-instrumentation-django`, `-psycopg`, `-redis`, `-celery`, the Python
  runtime metrics).

## Names

- Use the OpenTelemetry semantic convention name when one exists:
  `http.server.request.duration`, `db.client.operation.duration`, `rpc.server.duration`.
- Otherwise: `<namespace>.<thing>.<measure>` in OpenTelemetry, which exports to Prometheus as
  `<namespace>_<thing>_<measure>_<unit>` with `_total` added to counters.
- Use base units and put the unit in the metric metadata: seconds, bytes, ratios from 0 to 1.
  Never milliseconds or percent.

## Types

- Counter for things that only go up: requests, errors, events.
- Histogram for durations and sizes. Never a gauge or an average for latency, because averages hide
  the slow tail that percentiles show.
- Gauge (or an up-down counter) for current values: queue depth, open connections.
- Count errors with the same metric as successes plus an outcome attribute
  (`error.type`, `outcome`), so error ratio is one query.

## Attributes (labels)

- Every attribute value comes from a small, fixed set: method, route template, status code, outcome.
- Never put user IDs, emails, raw URLs, request IDs or free text in attributes: each new value
  creates a new time series. Put them in logs and traces instead.
- Use the route template (`/movies/<int:pk>/`, Django's `request.resolver_match.route`), never
  the concrete path.
