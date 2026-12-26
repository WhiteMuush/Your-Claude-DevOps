# Sampling and correlation

## Sampling

Tracing everything costs too much, tracing nothing is useless. The decision is made explicitly.

| Strategy | Principle | When |
|---|---|---|
| **Head-based** | The decision is made at the start, at the root, and propagated | Simple default, predictable volume |
| **Tail-based** | The collector keeps the complete trace once finished, based on what happened in it | When you want 100% of errors and slow traces |
| **Parent-based** | A service follows the decision received from its parent | To be enabled everywhere, whatever the strategy |

Two rules:

- **The decision must be consistent across the whole trace.** If each service decides for itself, you get traces with holes, unusable. Hence `parent-based` everywhere.
- **Keep everything abnormal**: errors and high latencies sampled at 100%, nominal traffic sampled low. This is the main argument for tail-based, which costs memory on the collector.

A rate of 1 to 10% on nominal traffic is almost always enough for diagnostics.

## Correlation between the three signals

This is what turns three separate tools into an investigation chain.

1. **Inject `trace_id` and `span_id` into every log line** emitted within a span's context. The path becomes: alert on a metric, then slow trace, then the exact logs of that trace.
2. **Exemplars**: attaching a `trace_id` to a metric point lets you jump from a latency spike to a real trace of that spike.
3. The same correlation identifier therefore crosses all three signals. Without it, each tool has to be searched by hand.

See `logging-setup` for the `trace_id` field on the logs side, and `metrics-setup` for the division of roles.
