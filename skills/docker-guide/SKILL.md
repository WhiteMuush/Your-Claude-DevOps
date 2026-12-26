---
name: docker-guide
description: Dockerfiles, Compose files and container hardening. Use for multi-stage builds, image size, build secrets, non-root users, health checks, compose hardening. Triggers on "Dockerfile", "docker build", "docker-compose", "compose.yaml", "container image".
---

# Docker

- Several stages. All dependencies to build, `prune` after: `npm ci --omit=dev` before the build breaks it.
- `USER 1000`, a number: Kubernetes cannot check a name.
- Exact version, and the digest in production. Never `latest`.
- No secret in `ARG`, `ENV` or a layer: `RUN --mount=type=secret`.
- No `curl` in the health check of an alpine image: it is not there.
- Ports on `127.0.0.1:` unless public. Docker bypasses `ufw`.
- Never mount `docker.sock`, never `privileged` without a written reason.

| Task | Read |
|---|---|
| Write or slim a Dockerfile | `dockerfile.md` |
| Compose file, container that misbehaves | `compose.md` |

Copy: `templates/Dockerfile` (Node), `compose.yaml`, `dockerignore`. Check: `hadolint Dockerfile`, `docker compose config --quiet`, `trivy image --severity HIGH,CRITICAL --ignore-unfixed IMAGE`.
