---
name: secrets-management
description: Secrets, leaks and rotation. Use when a password, token or key appears in code, or to choose between SOPS, Vault, External Secrets and OIDC. Triggers on "secret", "leaked token", "password in git", "SOPS", "Vault", "OpenBao", "External Secrets", "rotation".
---

# Secrets

- The best secret does not exist: OIDC, managed identity, workload identity first.
- **Leaked? Revoke or rotate first**, clean Git after. Never print the value, name its type and place.
- A mounted file rather than an environment variable, never a command argument.
- One secret per application and environment, with an owner. Base64 protects nothing.

| Situation | Solution |
|---|---|
| CI to cloud | OIDC |
| Small team, GitOps | SOPS with age or KMS |
| Kubernetes, secrets in a cloud vault | External Secrets |
| Many teams, short-lived credentials, audit | Vault (BSL) or OpenBao |
| Ansible only | ansible-vault |

| Task | Read |
|---|---|
| Leak, detection | `leak.md` |
| SOPS | `sops.md`, copy `templates/sops.yaml` to `.sops.yaml` |
| External Secrets | `external-secrets.md`, copy `templates/externalsecret.yaml` |
| Give a secret to an application, rotate it | `delivery.md` |
