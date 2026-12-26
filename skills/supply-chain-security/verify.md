# Check before running

A signature that nobody checks protects nothing. Always give the expected identity: without it, a valid signature from anyone is accepted.

```bash
cosign verify "$IMAGE@$DIGEST" \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-identity-regexp '^https://github\.com/acme/shop-api/\.github/workflows/release\.yml@refs/tags/v'
gh attestation verify "oci://$IMAGE@$DIGEST" --repo acme/shop-api
```

In the cluster, with Kyverno:

Template: `templates/image-policy.yaml`.

`Audit` first, then `Deny`. The policy only covers the images it matches: also refuse the other registries, see `kubernetes-hardening`.
