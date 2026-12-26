# Release a chart

## Release

```bash
helm dependency build ./chart            # installs what Chart.lock says; "update" changes the lock
helm lint --strict ./chart -f values-prod.yaml
helm template shop ./chart -f values-prod.yaml | kubeconform -strict -summary -ignore-missing-schemas
helm diff upgrade shop ./chart -n shop -f values-prod.yaml
helm upgrade --install shop ./chart -n shop -f values-prod.yaml --rollback-on-failure --timeout 5m
helm history shop -n shop && helm rollback shop 4 -n shop
```

Helm 4 renamed `--atomic` to `--rollback-on-failure`, and `--force` to `--force-replace`. On a Helm 3 client, use the old names.

## Traps

| Trap | Fix |
|---|---|
| Secret in values or `--set password=` | Readable in the release (`helm get values`) and in the shell history. Reference a Secret made by External Secrets: `secrets-management` |
| Rollback seen as a full undo | It does not undo a database migration or restore a volume |
| CRDs in `crds/` | Installed once, never upgraded nor deleted. Manage them apart |
| Release stuck in `pending-upgrade` | `helm rollback` to the last good revision, never a second upgrade on top |
| Bitnami dependency from an old tutorial | The free catalogue was reduced in 2025. Use the chart of the project itself |
| `ingress-nginx` annotations | That controller is retired since March 2026: `kubernetes-guide` |
| `lookup` in a template | Empty with `helm template` and Argo CD, so the result differs |
