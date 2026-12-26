# Stacks and updates

## Stack

Template: `templates/stack.yml`.

```bash
API_VERSION=1.4.0 docker stack deploy --with-registry-auth --prune -c stack.yml shop
docker stack ps shop --no-trunc          # the reason a task failed is here
docker service logs --tail 100 -f shop_api
docker service rollback shop_api
```

## Traps

| Trap | Fix |
|---|---|
| Default `order: stop-first` | `start-first` for stateless services. Keep `stop-first` for a database: two copies on one volume corrupt it |
| No health check | A task counts as healthy as soon as it starts, so the rollback never triggers |
| Local volume and several nodes | The data stays on the first node. Pin the service with a label, or use network storage |
| `latest` | Nodes can run different versions, and rollback means nothing |
| `depends_on` | Ignored by `stack deploy`: the application must retry its connections |
| Drained node comes back | Tasks do not move back alone: `docker service update --force <service>` |

Maintenance: drain, wait for `docker node ps <node>` to be empty, update, set `--availability active`. One manager at a time.

Images: `docker-guide`.
