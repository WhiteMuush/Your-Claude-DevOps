---
name: github-actions-expert
description: GitHub Actions workflows. Use for triggers, permissions, pinned actions, matrix, cache, reusable workflows, environments, OIDC, and workflow security. Triggers on "GitHub Actions", ".github/workflows", "workflow", "reusable workflow".
---

# GitHub Actions

- `permissions: {}` at the top, then what each job needs. `persist-credentials: false` on checkout.
- Every action and reusable workflow pinned to a full commit, version in a comment. Find it with `git ls-remote --tags https://github.com/OWNER/REPO`.
- Never `${{ github.event... }}` inside `run:`. Pass it by `env:`.
- Never run the code of a pull request in `pull_request_target`.
- Never cancel a running deployment: `cancel-in-progress: false`.
- `timeout-minutes` on every job. Cloud access by OIDC, limited to one environment.

| Task | Read |
|---|---|
| Write CI, deployment, reusable workflow | `workflows.md` |
| Review a workflow, required check stuck or skipped | `security.md` |

Copy: `templates/ci.yml`, `deploy.yml`, `reusable-deploy.yml`. Check: `actionlint`, `zizmor .github/workflows`. Scans: `devsecops-pipeline`. Signed images: `supply-chain-security`.
