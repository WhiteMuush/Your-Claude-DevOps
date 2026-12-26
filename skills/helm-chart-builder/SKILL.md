---
name: helm-chart-builder
description: Helm charts and releases. Use for chart structure, templates, values, schema, dependencies, upgrades and rollbacks. Triggers on "helm", "Helm chart", "values.yaml", "Chart.yaml", "helm upgrade".
---

# Helm

- A value only for what differs between environments. Types checked by `values.schema.json`.
- `selectorLabels` never change after the first install.
- No `replicas` when an autoscaler runs. `checksum/config` to restart on a new ConfigMap.
- No secret in values or `--set`: it is readable in the release.
- A rollback does not undo a database migration.
- Helm 4: `--rollback-on-failure`. Helm 3: `--atomic`.

| Task | Read |
|---|---|
| Write or change a chart | `chart.md` |
| Install, upgrade, repair a release | `release.md` |

Copy: `templates/Chart.yaml`, `values.yaml`, `deployment.yaml` (replace `payment-api`; helpers come from `helm create`). Check: `helm lint --strict`, then `helm template ... | kubeconform -strict`.
