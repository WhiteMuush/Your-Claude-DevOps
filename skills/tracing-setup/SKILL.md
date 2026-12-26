---
name: tracing-setup
description: Distributed tracing with OpenTelemetry. Use for context propagation, span names, attributes, errors, sampling, link with logs and metrics. Triggers on "tracing", "OpenTelemetry", "OTel", "span", "trace_id", "traceparent", "Tempo", "Jaeger".
---

# Distributed tracing

- **Propagation first.** Follow one real `trace_id` through every service, queues and jobs included, before anything else.
- W3C `traceparent`, in message headers for queues.
- Span name without identifiers: `GET /orders/{id}`. Identifiers are attributes.
- One span per process boundary and per input or output, not per function.
- A failed span has an error status, set once, where the error is handled.
- No secret, personal data or full SQL query in attributes.
- `parent-based` sampling everywhere, 100 % of errors and slow traces kept.
- `trace_id` in every log line.

| Task | Read |
|---|---|
| Broken or orphan traces | `propagation.md` |
| Name spans, attributes, errors | `spans.md` |
| Volume, sampling, link with logs and metrics | `sampling.md` |
