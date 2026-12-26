# External Secrets

Template: `templates/externalsecret.yaml`.

One `SecretStore` per namespace, limited to its own path. A `ClusterSecretStore` open to all lets each namespace read everything. The result is a normal Kubernetes Secret: protect it with RBAC and etcd encryption, see `kubernetes-hardening`.
