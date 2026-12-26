---
name: supply-chain-security
description: Software supply chain. Use for pinned dependencies, SBOM, image signing with cosign, provenance, SLSA, signature checks at deployment. Triggers on "supply chain", "SBOM", "cosign", "sigstore", "SLSA", "provenance", "attestation", "sign the image".
---

# Supply chain

Two questions: can someone put code in what we build, and can we prove that what runs is what we built?

In this order:

1. Lock files, frozen install, a few days of delay on new versions, install scripts off.
2. Actions, images and tools pinned by commit, digest or checksum.
3. Sign **the digest, never the tag**, with provenance and SBOM.
4. Check at deployment, **with the expected identity**: without it, anyone's valid signature passes.

Signing without a key writes the repository name in a public log.

| Task | Read |
|---|---|
| Dependencies, registries, base images | `dependencies.md` |
| Sign, SBOM, provenance, SLSA level | `sign.md`, copy `templates/release.yml` |
| Verify by command or in the cluster | `verify.md`, copy `templates/image-policy.yaml` |
