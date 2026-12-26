---
name: kubernetes-guide
description: Kubernetes workloads and troubleshooting. Use to write Deployments, probes, resources, Services, Gateway routes, and to find why a pod fails. Triggers on "kubectl", "pod", "CrashLoopBackOff", "ImagePullBackOff", "OOMKilled", "Pending", "manifest", "Deployment".
---

# Kubernetes

- Before any command: `kubectl config current-context`, and `-n` each time. On production, read only, and show `kubectl diff -f` before a change.
- Do not delete a failing pod: its state and its logs are the evidence.
- Liveness never checks the database. Memory limit equal to request, CPU limit only with a reason.
- `ingress-nginx` is retired since March 2026: Gateway API for new work.

A pod fails? Start with these, then read `debug.md` only if the cause is not obvious:

```bash
kubectl describe pod POD -n NS
kubectl logs POD -n NS --previous
kubectl get events -n NS --sort-by=.lastTimestamp | tail -20
```

| Task | Read |
|---|---|
| Error state, exit code, Service without answer | `debug.md` |
| Write a Deployment, expose it, upgrade the cluster | `workload.md` |

Copy: `templates/workload.yaml` (Deployment, ServiceAccount, Service, disruption budget) and `httproute.yaml`; replace `shop` and `api`. Rights, network, policies: `kubernetes-hardening`.
