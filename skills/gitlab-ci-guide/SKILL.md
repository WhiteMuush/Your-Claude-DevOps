---
name: gitlab-ci-guide
description: GitLab CI/CD pipelines. Use for .gitlab-ci.yml jobs, rules, needs, cache, artifacts, runners, components, environments, review apps, OIDC tokens. Triggers on "GitLab CI", ".gitlab-ci.yml", "GitLab runner", "GitLab pipeline".
---

# GitLab CI

- `rules:`, never `only`/`except`. First match wins, no match means no job.
- `workflow:rules` to avoid the double pipeline of a merge request.
- Deployment: `resource_group`, `interruptible: false`.
- Artifacts carry results and expire (`expire_in`). Cache only speeds up.
- Components pinned to a version, included projects to a commit.
- `id_tokens` for the cloud, limited to the project and the protected branch.
- The security templates report, they do not block.

| Task | Read |
|---|---|
| Write or split a pipeline, job missing or stuck | `pipeline.md` |
| Cloud access, scanners | `security.md` |
| Register or secure a runner | `runners.md` |

Copy: `templates/gitlab-ci.yml`. Check: `glab ci lint`, and `gitlab-ci-local` to run a job (`gitlab-runner exec` was removed).
