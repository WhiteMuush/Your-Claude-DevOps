# Names, types, what to measure

## Naming: mandatory convention

**The same convention on every project**, like the console format of `logging-setup`. A metric name can be read without documentation.

```
<namespace>_<subject>_<unit>[_total]
```

```
http_requests_total                     request counter
http_request_duration_seconds           latency histogram
queue_messages_pending                  queue depth gauge
process_resident_memory_bytes           memory gauge
```

Formatting rules:

| Rule | Detail |
|---|---|
| **Base units only** | `seconds`, `bytes`, `ratio`. Never `ms`, `mb`, `percent` |
| **The unit is in the name** | A name without a unit forces you to open the code to know what you are reading |
| **`_total` suffix** on every counter | Makes the type readable at a glance and in queries |
| **No type suffix** elsewhere | No `_gauge`, no `_histogram` |
| **Namespace = the service or component** | `checkout_`, `ingest_`, not the team or the environment |
| **Snake case, in English, plural for things that are counted** | `requests`, `errors`, `messages` |

What identifies an instance (environment, region, host, version) is a **label**, never part of the name. One name per environment makes any aggregation impossible.

## Choosing the type

| Type | When | Pitfall |
|---|---|---|
| **Counter** | A quantity that only grows: requests, errors, bytes sent | Always read as a rate, never as a raw value. The absolute value means nothing after a restart |
| **Gauge** | An instantaneous value that goes up and down: open connections, queue depth, memory | A gauge sampled every 30 seconds misses spikes. If the spike matters, count the event |
| **Histogram** | A distribution: latency, response size | Expensive, see the buckets section |

**Count errors as a label of the main counter**, not as a separate counter: `http_requests_total{status="500"}`. Otherwise the error rate becomes a division between two series that do not always line up.

Quick decision rule: if the question is "how many times", it is a counter. If it is "how many right now", a gauge. If it is "how fast for most cases", a histogram.

## What to measure

Two complementary methods, to be applied in full rather than halfway.

**RED, for anything that handles requests** (API, queue consumer, job):

- **Rate**: the throughput, requests per second
- **Errors**: the failure rate, as a proportion of throughput
- **Duration**: the latency distribution

**USE, for any resource** (CPU, memory, disk, connection pool, threads):

- **Utilization**: the occupancy rate
- **Saturation**: what is waiting, the queue. The most predictive signal and the one most often forgotten
- **Errors**: the failures of the resource itself

Saturation is what lets you act **before** the incident. 100% utilization is not a problem if nothing is waiting.

Do not instrument what nobody will look at: every metric costs storage and attention. A metric that appears neither in a dashboard, nor in an alert, nor in a recent investigation should be deleted.
