# Cluster, nodes and detection

## Secrets, API and nodes

- Encrypt Secrets in etcd, with a KMS when possible. The API always shows them decrypted: check in etcd that the value starts with `k8s:enc:`.
- API server reachable from known addresses only, anonymous access off, short-lived credentials through SSO.
- `automountServiceAccountToken: false` unless the pod calls the API.
- Supported minor version, nodes replaced rather than patched by hand.
- Untrusted code: gVisor or Kata through `runtimeClassName`.

## Detect

- Audit log sent outside the cluster: `Metadata` level by default, never request bodies for Secrets.
- Falco or Tetragon: start with a shell in a container, a write in a binary folder, access to a service account token, an unexpected outgoing connection.
- An alert without an owner and a procedure is noise. Isolate the pod with a NetworkPolicy and keep it for the investigation, rather than deleting it.

## Check

```bash
kube-bench run --targets node                        # CIS; managed clusters have their own profile
trivy k8s --report summary --severity HIGH,CRITICAL
kyverno test ./policies
```
