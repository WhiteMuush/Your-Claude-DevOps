# Rules, PromQL, Alertmanager

## Rules

Alert on what users feel (errors, latency), then on what will break soon (disk, certificates, quota). An alert nobody acts on gets deleted.

Template: `templates/rules.yml`.

`14.4 * 0.001` is for a 99.9 % objective over 30 days: at that pace, one hour uses 2 % of the error budget. The long window avoids noise, the short one ends the alert quickly.

## PromQL

```promql
histogram_quantile(0.99, sum by (le, job) (rate(http_request_duration_seconds_bucket[5m])))
100 * (1 - avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])))
predict_linear(node_filesystem_avail_bytes{mountpoint="/"}[6h], 24 * 3600) < 0
sum by (namespace, pod) (increase(kube_pod_container_status_restarts_total[1h])) > 3
```

- `rate` before `sum`, never the reverse: a restart would look like a huge jump.
- The range of `rate` covers at least four scrapes.
- A missing series does not fire an alert. Use `absent()` for a job that must exist.

## Alertmanager

Template: `templates/alertmanager.yml`.

`match` and `match_re` are deprecated: write `matchers`. Watch Prometheus itself with an always-firing alert sent to an outside service, which warns when it stops.
