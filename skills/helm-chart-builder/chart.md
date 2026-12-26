# Write a chart

## Chart

Template: `templates/Chart.yaml`.

Template: `templates/values.yaml`.

`values.schema.json` checks types and required values on `lint`, `install` and `upgrade`. It is the cheapest protection against a typo in a values file.

## Deployment template

Template: `templates/deployment.yaml`.

- `selectorLabels` never change after the first install: the field is immutable, and the upgrade fails. No version in them.
- `replicas` left out when an autoscaler runs, or each upgrade resets it.
- `checksum/config` restarts the pods when the ConfigMap changes.
- Probes, disruption budget, spreading: see `kubernetes-guide`.
