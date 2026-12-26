# Install and scrape

## Install

On Kubernetes, `kube-prometheus-stack` brings everything:

```bash
helm upgrade --install monitoring oci://ghcr.io/prometheus-community/charts/kube-prometheus-stack \
  -n monitoring --create-namespace -f values.yaml
```

Template: `templates/values.yaml`.

With this chart, declare targets with `ServiceMonitor`, not with annotations. Pin the chart version in production.

## Scrape without the operator

Template: `templates/prometheus.yml`.

The address needs both labels: taking only the port annotation replaces the whole address with a port number.

## Grafana

- Dashboards and data sources provisioned from Git. What is edited in the interface is lost or forgotten.
- One dashboard per service: rate, errors, duration, saturation, and deployments as annotations.
- Never expose Prometheus or Alertmanager: they have no login by default.
