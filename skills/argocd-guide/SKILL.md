---
name: argocd-guide
description: GitOps with Argo CD. Use for Applications, projects, sync policies, waves and hooks, ApplicationSets, rollback, access rights. Triggers on "Argo CD", "ArgoCD", "GitOps", "ApplicationSet", "app of apps".
---

# Argo CD

- Git is the only way in. A `kubectl edit` is drift.
- `prune: true` deletes what leaves Git: not in production without a sync window.
- `PreSync` hooks run before every wave. Waves only order resources inside a phase.
- **Rollback: revert the commit.** In an emergency, `argocd app rollback` refuses while automated sync is on: `argocd app set APP --sync-policy none`, then `argocd app rollback APP ID`, then fix Git before turning it on again.
- Never the `default` project. Never a secret in clear text in Git (`secrets-management`).
- Only the last three minor versions are supported.

| Task | Read |
|---|---|
| Create an Application, a project, many clusters | `applications.md` |
| Migration job, CRD order, endless `OutOfSync`, alerts | `sync.md` |

Copy and adapt: `templates/application.yaml`, `project.yaml`, `applicationset.yaml`. Check: `argocd app diff APP`.
