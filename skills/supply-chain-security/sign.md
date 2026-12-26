# Build, sign, prove

## Build, sign, prove

Template: `templates/release.yml`.

- **Sign the digest, never the tag.** A tag can point to another image a second later.
- Signing without a key uses the identity of the workflow: nothing to store or to rotate. The signature is written in a public log, with the name of the repository. For a private project, check that this is acceptable, or use a KMS key.
- The release job uses no cache that a pull request can write.
- cosign 3 writes a new signature format. Update the tools that verify before the ones that sign.

SBOM, made from the final image and attached to it:

```bash
trivy image --format cyclonedx --output sbom.json "$IMAGE@$DIGEST"
cosign attest --yes --type cyclonedx --predicate sbom.json "$IMAGE@$DIGEST"
```

An SBOM is useful the day a vulnerability comes out: keep it where you can search all of them.

## SLSA in short

| Build level | Means |
|---|---|
| L1 | Provenance exists |
| L2 | Signed by a hosted build service |
| L3 | The build is isolated, and the job cannot forge its own provenance |

The release template reaches L2. For L3, put the build in a reusable workflow that the projects cannot change. The level says how it was built, not that the code is safe.
