# Pods and access

## Pods: Pod Security Standards

Template: `templates/namespace.yaml`.

See what would break before enforcing: `kubectl label --dry-run=server --overwrite ns shop pod-security.kubernetes.io/enforce=restricted`. Fix, then move `enforce` to `restricted`. Only system namespaces that need the node (CNI, storage, Falco) stay `privileged`.

## Access: RBAC

Template: `templates/rbac.yaml`.

Rights that lead to full control, even if they look small:

- `create` on pods: mounts any Secret and uses any service account of the namespace.
- `list` or `watch` on secrets: returns the values, like `get`.
- `escalate`, `bind`, `impersonate`, and `create` on `serviceaccounts/token`.
- `nodes/proxy`, persistent volumes with `hostPath`, admission webhooks, `patch` on namespaces (removes the Pod Security labels).

`RoleBinding` rather than `ClusterRoleBinding`, no `*`, nobody in `system:masters`. Check with `kubectl auth can-i --list -n shop --as=system:serviceaccount:shop:api`.
