# Write a workload

## Reference workload

Template: `templates/workload.yaml`.

- **Liveness never checks the database.** If it does, one slow database restarts every pod at once. That check belongs to readiness.
- **Memory:** limit equal to request. **CPU:** a request always, a limit only with a reason, because it slows the application even on an idle node.
- **`preStop` sleep:** traffic still arrives for a few seconds after the stop begins. The application must also handle SIGTERM.
- A disruption budget with `maxUnavailable: 0`, or `minAvailable` equal to the replicas, blocks every node upgrade.
- With an autoscaler, remove `replicas` from the manifest.

## Traffic from outside

The community `ingress-nginx` controller is retired since March 2026 and gets no security fix. The Ingress API still works with other controllers. For new work, use the Gateway API; `ingress2gateway` converts what exists.

Template: `templates/httproute.yaml`.

## Check

`kubeconform -strict -summary`, `kubectl apply --dry-run=server -f`, `kube-linter lint`, and `pluto detect-files` before an upgrade for removed APIs. Upgrade one minor version at a time, control plane first.

Access, isolation, policies: `kubernetes-hardening`. Charts: `helm-chart-builder`.
