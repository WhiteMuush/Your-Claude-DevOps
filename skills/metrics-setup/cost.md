# Cardinality and histograms

## Cardinality: the only mistake that really costs

**A time series is created for each combination of label values.** Cardinality is a product, not a sum: 5 methods × 40 routes × 8 statuses = 1600 series for a single metric. Adding a label with 1000 values multiplies it by 1000.

Effectively forbidden as label values:

- User, order, session or request identifier
- IP address, email address
- **Raw URL**: template the path (`/orders/{id}`), otherwise every identifier creates a series
- Error message or exception trace
- Timestamp in any form

This information already exists elsewhere: it belongs in logs and traces, not in metrics. That is the division of roles between the three signals.

Test before adding a label: **"how many distinct values will this label take in a year, in the worst case?"** If the answer is not a small, bounded and known number, the answer is no.

A cardinality explosion does not show up in development. It shows up in production, when the metrics server saturates.

## Histograms, buckets and quantiles

- **Buckets are chosen based on the latency target**, not left at the default. You need a bucket exactly at the objective's value, otherwise the SLO compliance rate cannot be computed.
- **Cost**: one series per bucket and per label combination. Ten buckets multiply cardinality by ten. Five to eight well-placed buckets are better than twenty.
- **The average describes nothing.** An 80 ms average can hide 5% of requests at 4 seconds. Reason in p95 and p99.
- **A quantile cannot be summed or averaged.** Averaging the p95 of three instances does not give the global p95. Aggregate the buckets first, compute the quantile afterwards.
- **p99 on low volume is noise.** At 50 requests per minute, it describes a single request.
