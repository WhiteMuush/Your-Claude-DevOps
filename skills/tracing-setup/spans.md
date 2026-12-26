# Spans, attributes, errors

## Span naming and granularity

A span name is **low cardinality**, like a metric name. Whatever varies goes into the attributes.

```
GET /orders/{id}          correct
GET /orders/48213         wrong, one span name per order
db.query orders           correct
SELECT * FROM orders ...  wrong, and a potential data leak
```

What to split into spans:

- **A process boundary**: incoming request, outgoing call, message publication or consumption. Non-negotiable.
- **An input/output operation**: database query, cache call, reading a large file.
- **A significant block of computation**, only if it is suspected of costing time.

What not to split: every function. A 400-span trace is unreadable, expensive, and says nothing more than a trace with 20 well-placed spans. Granularity gets finer where an investigation actually lacked information.

Follow the **OpenTelemetry semantic conventions** for standard attributes (`http.request.method`, `server.address`, `db.system.name`). A home-made attribute where a convention exists costs compatibility with all the tooling.

## Attributes, events, errors

- **Attributes describe the span.** An exception is not an attribute: recent conventions record it as a log linked to the span, and older libraries as a span event.
- **A failed span carries an explicit error status.** Without it, it is counted as successful in every derived statistic.
- **The error is marked where it is handled**, not at every level that relays it. Otherwise a single failure shows up as ten.
- The same prohibitions as for logs apply to attributes: **no secret, no token, no personal data, no entire request body**. Traces are exported to a third-party backend, often less protected than logs.
- An SQL query as an attribute exposes the values. Log the operation and the table, not the full query.
