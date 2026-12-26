---
name: prometheus-grafana-setup
description: Prometheus, Alertmanager and Grafana setup. Use for scraping, PromQL, recording and alerting rules, routing, dashboards as code. Triggers on "Prometheus", "Grafana", "Alertmanager", "PromQL", "monitoring", "alerting".
---

# Prometheus and Grafana

- With the operator, targets are `ServiceMonitor`, not annotations, and `serviceMonitorSelectorNilUsesHelmValues: false`.
- Alert on what users feel, then on what will break soon. Each alert has a procedure.
- `rate` before `sum`. Range of at least four scrapes.
- A missing series fires nothing: `absent()`.
- `matchers`, not `match`. Tokens in files (`api_url_file`).
- Dashboards from Git. Prometheus and Alertmanager never exposed: no login by default.

| Task | Read |
|---|---|
| Install, scrape, dashboards | `install.md` |
| Rules, queries, routing | `alerting.md` |

Copy from `templates/`: `values.yaml` (chart), `prometheus.yml`, `rules.yml`, `alertmanager.yml`. Check: `promtool check config`, `promtool check rules`, `amtool check-config`. What to measure: `metrics-setup`.
