# Order inside a sync, and drift

## Order inside a sync

Phases come first (`PreSync`, `Sync`, `PostSync`), waves order resources **inside** a phase. A `PreSync` job runs before every `Sync` resource, whatever its wave.

| Need | Do |
|---|---|
| Migration before the application | Job with `argocd.argoproj.io/hook: PreSync` and `hook-delete-policy: BeforeHookCreation` |
| Migration that needs a ConfigMap or a Secret of the same sync | Not `PreSync`, they do not exist yet. Normal Job, wave `0`, application in wave `1` |
| CRD, then its resources | Wave `-1` for the CRD, and `SkipDryRunOnMissingResource=true` on the resource |

## Traps

- Endless `OutOfSync`: a controller or a default value changes the field. Use `ignoreDifferences` on that field, not on the whole resource.
- Custom resource with no health: write a Lua check, or the waves do not wait for it.
- Alerts: `argocd_app_info{health_status!="Healthy"}` and `argocd_app_info{sync_status="OutOfSync"}`. `argocd_app_health_status` no longer exists since 3.0.
- Local `admin` account: disable it once SSO works. `policy.default: ""` rather than `role:readonly`, which shows every project.
- Secrets never in Git in clear text: `secrets-management`.

Check: `argocd app diff shop-prod`, `kustomize build apps/shop/overlays/prod | kubeconform -strict`.
