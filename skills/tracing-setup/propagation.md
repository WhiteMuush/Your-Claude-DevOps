# Context propagation

**A broken trace is worthless.** An orphan span is worse than no trace at all: it gives the illusion of coverage. It is the only point to validate before investing in naming or attributes.

The context travels in the **W3C `traceparent`** header (standard format, to be preferred over proprietary formats). It must cross:

| Boundary | Point of attention |
|---|---|
| Outgoing HTTP call | The instrumented client injects the header. A hand-built client does not |
| Queued message | The context goes in the **message headers**, not in its business body |
| Asynchronous or batch job | The producer's context must be serialized with the task, otherwise the trace stops at the enqueue |
| Gateway, proxy, load balancer | Check that the header is forwarded and not filtered |
| Team or vendor boundary | Agree on the format upfront, not afterwards |

Validation test: take a real `trace_id` and check that it appears **in every service it crosses**. As long as this test fails, do not refine the rest.
