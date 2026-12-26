# Dockerfile

## Dockerfile

Template: `templates/Dockerfile`.

- **Install all dependencies to build, prune after.** `npm ci --omit=dev` before the build removes the compiler the build needs.
- **Numeric `USER`.** Kubernetes cannot check `runAsNonRoot` against a name and refuses to start the pod.
- **Leave the code owned by root.** The process can read it and cannot rewrite it.
- **Exec form** (`["node", ...]`): the shell form does not pass SIGTERM on, so every stop waits for the kill timeout.
- **Copy the lock file before the sources**, or each code change reinstalls everything.
- Pin the exact version, and the digest in production (`image:1.2.3@sha256:...`). Let Renovate or Dependabot update it. Never `latest`.
- Compiled languages: end on distroless or `scratch`. Debug with `docker debug` or `kubectl debug`, not with a shell in the image.

`.dockerignore` is required: `.git`, `.env*`, `*.pem`, `*.key`, `node_modules`, `.ssh`.

## Build secrets

`ARG`, `ENV`, a copied `.env`, or a file deleted in a later `RUN` all stay readable in the image.

```dockerfile
RUN --mount=type=secret,id=npm_token,env=NPM_TOKEN npm ci
```

```bash
docker build --secret id=npm_token,src=./npm_token.txt -t app:1.0.0 .
```

At runtime, mount secrets as files. See `secrets-management`.
