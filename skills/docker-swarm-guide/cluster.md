# Swarm cluster and secrets

## Cluster

```bash
docker swarm init --advertise-addr 10.0.0.10
docker swarm join-token worker
docker node update --availability drain manager-1   # managers run no workload
```

- Odd number of managers: 3 survive one failure, 5 survive two. Never more than 7.
- Open between nodes only: 2377/tcp, 7946/tcp+udp, 4789/udp.
- `docker swarm update --autolock=true` protects the Raft keys on disk. Keep the unlock key elsewhere.
- **Quorum lost:** running services keep running, but nothing can be changed. On a surviving manager: `docker swarm init --force-new-cluster --advertise-addr <ip>`, then add managers again.

## Secrets

```bash
openssl rand -base64 32 | tr -d '\n' | docker secret create db_password_v1 -
```

A secret cannot be changed in place. Create `db_password_v2`, update the service with `--secret-rm` and `--secret-add source=db_password_v2,target=db_password`, then remove the old one. `echo` adds a line break to the value and leaves it in the shell history.
