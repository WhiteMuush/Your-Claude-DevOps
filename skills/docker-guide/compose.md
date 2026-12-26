# Compose and runtime traps

## Compose

Template: `templates/compose.yaml`.

## Traps

| Trap | What happens |
|---|---|
| `ports: "3000:3000"` | Published on every interface, and Docker's rules bypass `ufw`. Bind to `127.0.0.1` |
| Health check with `curl` | Missing from alpine and distroless images, so the container is always unhealthy |
| Expecting a restart when unhealthy | Docker alone only reports it. Swarm and Kubernetes act, and Kubernetes ignores `HEALTHCHECK` |
| Adding back `NET_BIND_SERVICE` | Only needed below port 1024 |
| Mounting `/var/run/docker.sock` | Same as giving root on the host |
| `privileged`, `network_mode: host`, `seccomp=unconfined` | Removes the isolation. Needs a written reason |
| Postgres 18 volume on `/var/lib/postgresql/data` | The image moved its data folder: mount `/var/lib/postgresql` |
