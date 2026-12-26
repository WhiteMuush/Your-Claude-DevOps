---
name: metrics-setup
description: Metric design. Use to name metrics, choose a type, limit label cardinality, apply RED and USE, set histogram buckets and SLOs. Triggers on "metrics", "cardinality", "histogram", "p95", "SLI", "SLO", "instrument".
---

# Metrics

- Name: `<namespace>_<subject>_<unit>[_total]`, base units (`seconds`, `bytes`, `ratio`). The environment is a label, never in the name.
- "How many times" is a counter, "how many now" a gauge, "how fast" a histogram.
- **No label without a small, known number of values**: no user, order, IP, raw URL or error message. Cardinality multiplies.
- Errors are a label of the main counter.
- Requests: rate, errors, duration. Resources: utilization, **saturation**, errors.
- One bucket exactly at the latency target. Never average a quantile.
- A metric without a dashboard, an alert or an investigation is deleted.

| Task | Read |
|---|---|
| Name or choose metrics | `design.md` |
| Series explosion, buckets, percentiles | `cost.md` |

One specific case belongs in a log (`logging-setup`), time between services in a trace (`tracing-setup`). Tools: `prometheus-grafana-setup`.
