# What runs, and what blocks

## What runs, and what blocks

| Stage | Check | Tool | Blocks |
|---|---|---|---|
| Commit | Secrets | gitleaks, plus push protection of the forge | Always |
| Pull request | Vulnerable code | Semgrep or CodeQL | New findings of high severity |
| Pull request | Dependencies | Trivy, osv-scanner | New critical or high, with a fix available |
| Pull request | Terraform, manifests, Dockerfile | Trivy config, Checkov, hadolint | New high findings |
| Pull request | The pipeline itself | zizmor, actionlint | Yes |
| Build | Image | Trivy | Critical with a fix available |
| Release | SBOM, signature, provenance | see `supply-chain-security` | Missing signature |
| Staging | Running application | ZAP baseline | No, creates tickets |
| Every night | Images in production | Trivy on the deployed digests | No, alerts the owner |

The nightly scan matters: an image that was clean at build time gets new vulnerabilities without any change.

## Traps

- `allow_failure` or `continue-on-error` left in place: the check looks green and does nothing.
- Findings sent to a dashboard nobody opens. Put them in the pull request.
- Two tools for the same check, with different answers.
- DAST against production, or without a login: it only sees the home page.

## Beyond scanners

Scanners miss access control and business logic. For each new feature that touches money, identity or personal data, spend 30 minutes on: what is being built, what can go wrong, what do we do about it, did it work. Protect logins, webhooks and file uploads with tests.
