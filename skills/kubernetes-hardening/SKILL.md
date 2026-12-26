---
name: kubernetes-hardening
description: Kubernetes security. Use for RBAC, Pod Security Standards, NetworkPolicy, admission policies, Kyverno, audit logs, Falco, CIS checks. Triggers on "RBAC", "Pod Security", "NetworkPolicy", "Kyverno", "Falco", "harden the cluster", "kube-bench".
---

# Kubernetes hardening

In this order, from the most useful to the most work:

1. Pod Security: `warn` first, then `enforce: restricted`. Privileged only for system namespaces.
2. RBAC: `RoleBinding`, no `*`. `create pods`, `list secrets`, `bind`, `escalate` and `impersonate` lead to full control.
3. NetworkPolicy: deny all, then allow. **Allow DNS**, or everything breaks. Some CNIs accept the policies and ignore them: test.
4. Admission: `Warn` and `Audit` first, then `Deny`, never on system namespaces.
5. Detection: audit log outside the cluster, Falco.

Kyverno 1.20 removed `ClusterPolicy`: use `ValidatingPolicy` and the other new types, even if most examples online show the old one.

| Task | Read |
|---|---|
| Pod Security, RBAC | `access.md` |
| Network | `network.md` |
| Admission, Kyverno | `admission.md` |
| etcd, API server, nodes, Falco, CIS audit | `cluster.md` |

Copy from `templates/`: `namespace.yaml`, `rbac.yaml`, `networkpolicy.yaml`, `admission-policy.yaml`. Signed images: `../supply-chain-security/verify.md`.
