---
name: devsecops-pipeline
description: Security scans in CI and what they block. Use to add secret detection, SAST, dependency, IaC and image scans, DAST, triage and exceptions. Triggers on "DevSecOps", "SAST", "semgrep", "gitleaks", "trivy", "security scan", "vulnerability", "CVE", "DAST".
---

# DevSecOps pipeline

- Few checks that block and are trusted, before adding more.
- Always block: secrets. Block when new: high severity in code, dependencies with a fix, infrastructure code.
- Scan the deployed images every night: a clean image gets new vulnerabilities without any change.
- A check with `allow_failure` or `continue-on-error` blocks nothing.
- Every exception has a reason, an owner and an end date.
- Pin the scanners, and give them no deployment secret: Trivy was attacked in March 2026.

| Task | Read |
|---|---|
| Choose the checks and the thresholds | `gates.md` |
| Sort or accept findings | `triage.md` |
| Add this to an old project | `adopt.md` |
| A secret was found | `../secrets-management/leak.md` |

Copy: `templates/security.yml` (GitHub Actions: gitleaks, Semgrep, Trivy). GitLab: `../gitlab-ci-guide/security.md`.
