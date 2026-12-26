# Admission policies

Simple rules need no extra tool: `ValidatingAdmissionPolicy` is built in.

Template: `templates/admission-policy.yaml`.

Kyverno adds signature checks, changes, generated resources and reports. **`ClusterPolicy` was removed in Kyverno 1.20**: use `ValidatingPolicy`, `MutatingPolicy`, `GeneratingPolicy` and `ImageValidatingPolicy`. Most examples online still use the old format. Migrate before the upgrade, or the cluster runs without policies.

Always start with `Warn` and `Audit`, read the results for a week, then `Deny`. Exclude the system namespaces, or a failing policy engine can lock the cluster.

Signature check of images: `supply-chain-security`.
