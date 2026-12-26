# Triage and exceptions

## Sort the findings

The CVSS score says how bad it could be, not whether it concerns you. Ask in this order:

1. **Exploited today?** Listed in CISA KEV: fix now.
2. **Reachable?** Is the vulnerable function called, is the service exposed?
3. **Likely?** A high EPSS score goes up the list.
4. **Fixable?** An available version means update. None means reduce the exposure, and set a review date.

Suggested delays, to adapt with the team: exploited, 48 hours; critical and exposed, 7 days; high, 30 days; the rest with normal updates.

## Exceptions

Each one has a reason, an owner and an end date. An exception without an end is a hidden vulnerability.

```yaml
# .trivyignore.yaml, passed with --ignorefile
vulnerabilities:
  - id: CVE-2026-00000
    paths: ["usr/lib/libexample.so"]
    statement: "Function not called by the application. Owner: shop team."
    expired_at: 2027-03-01
```

- Semgrep: `# nosemgrep: rule-id` with the reason on the line above.
- gitleaks: the fingerprint in `.gitleaksignore`, only for a proven false positive. A real secret is revoked first: `secrets-management`.
- For customers, publish the decision as VEX next to the SBOM.
