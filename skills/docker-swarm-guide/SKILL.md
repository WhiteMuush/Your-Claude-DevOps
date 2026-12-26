---
name: docker-swarm-guide
description: Docker Swarm clusters, stacks and services. Use for quorum, overlay networks, rolling updates, rollbacks, Swarm secrets, node maintenance. Triggers on "Docker Swarm", "docker stack", "docker service", "overlay network".
---

# Docker Swarm

Fits a small team with Compose files and a few nodes. Autoscaling, fine access rights or many teams: Kubernetes.

- 3 or 5 managers, drained. Quorum lost: services run, but nothing can be changed.
- `order: start-first` for stateless services, `stop-first` for a database.
- Without a health check, the automatic rollback never triggers.
- A secret cannot change in place: create `_v2`, swap, remove the old one.
- A local volume stays on its node: pin the service with a label.
- `depends_on` is ignored by `stack deploy`.

| Task | Read |
|---|---|
| Create or repair a cluster, rotate a secret, maintain a node | `cluster.md` |
| Write, deploy or roll back a stack | `stack.md` |

Copy: `templates/stack.yml`. First command when a task fails: `docker stack ps STACK --no-trunc`.
