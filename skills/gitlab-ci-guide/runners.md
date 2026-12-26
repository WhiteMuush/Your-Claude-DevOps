# Runners

```bash
gitlab-runner register --non-interactive --url https://gitlab.example.com \
  --token "$RUNNER_TOKEN" --executor docker --docker-image alpine:3.23
```

- With a `glrt-` token, tags, protection and locking are set in GitLab when the runner is created. `--tag-list` no longer applies.
- `privileged = true` gives a job root on the host. Keep it on an isolated runner that only serves protected branches, or build with BuildKit rootless.
- Never share a runner between public forks and production deployments.
- `docker+machine` is deprecated: use the autoscaler (Fleeting) or the Kubernetes executor.
