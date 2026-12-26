# Levels

Choose the level according to who must react. On the console side, `fatal:` and `unreachable:` carry ERROR, `[WARNING]:` carries WARN, `TASK`, outcomes and indentation carry INFO.

| Level | Recipient | Validation test |
|---|---|---|
| ERROR | An on-call engineer, potentially at night | If nobody needs to be woken up, it is not ERROR |
| WARN | Someone rereading the logs tomorrow morning | Absorbed degradation, but abnormal |
| INFO | A post-incident investigation | State transitions, not loops |
| DEBUG | The developer, locally | Disabled in production by default |

- **An error caught and rethrown is logged twice.** Log where you decide what to do, propagate elsewhere.
- **ERROR in a retry loop**: the collector receives thousands of lines and the alert becomes unusable. Log WARN on each attempt, ERROR only once when giving up.

Timestamps are ISO 8601, in UTC. The level must be changeable **without redeployment**: an environment variable read at startup at minimum, an admin endpoint if the service is slow to restart.
