# Security of workflows

## Security of the workflow itself

| Risk | Rule |
|---|---|
| Script injection | A title, a branch name or a comment is attacker input. Pass it by `env:`, then use `"$TITLE"`. Never `${{ github.event... }}` inside `run:` |
| `pull_request_target`, `workflow_run` | They run with secrets. Never check out or run the code of the pull request there |
| Reusable workflow at `@main` | Same rule as actions: pin the commit |
| Cache poisoning | A release job does not restore a cache that pull requests can write |
| Self-hosted runner | Ephemeral, and never on a public repository |
| Changes in `.github/workflows` | Review required through `CODEOWNERS` |
| Which actions may run | Allow-list in the organization settings, with SHA pinning enforced |

## Traps

- A required check skipped by `paths:` stays pending and blocks the merge. Filter inside the job, or add a final job that always runs.
- A job skipped by a failed `needs` counts as a success for branch protection. End with a job in `if: always()` that checks `needs.*.result`.
- `GITHUB_TOKEN` commits do not start other workflows.
- Artifacts are public on a public repository, and may contain `.git` with a token if `persist-credentials` was left on.
