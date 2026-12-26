# Console output of a script

Reuse its vocabulary, its palette and its `PLAY RECAP`. It already answers the questions an operator asks.

| Outcome | Meaning | Color |
|---|---|---|
| `ok` | already in the desired state, nothing done | green |
| `changed` | was not, this run changed it | yellow |
| `skipping` | does not apply, or cannot be evaluated here | cyan |
| `unreachable` | the thing could not be contacted | bright red |
| `fatal` | contacted, evaluated, and it is wrong | red |

The two that everyone forgets are the two that matter:

- **`changed` makes idempotence visible.** A second run at `changed=0` proves it, where a comment only claims it.
- **`unreachable` separates the network from the configuration.** Without it, a silent API is reported as a broken config, and that false alarm is what makes people stop reading the output.

```
TASK [github : workflows can be triggered by hand] *****************
fatal:       [backend] ci-cd.yml has no workflow_dispatch
             add it, and widen the 'if: github.event_name' guards

PLAY RECAP ********************************************************
doctor      : ok=11  unreachable=0   failed=4   skipped=0
```

- `TASK`, outcomes, details and `PLAY RECAP` go to stdout. `[WARNING]:`, `fatal:` and `unreachable:` go to **stderr**.
- Details are indented under the task. `TASK` lines are filled with asterisks up to 80 columns.
- The outcome word stays readable without color. No color when the output is not a terminal or `NO_COLOR` is set. No emoji, no `DEBUG` on screen, no `clear`.

### The words come from the tool, the form comes from Ansible

Ansible provides the **form**: `TASK [...]`, one outcome per line, the palette, the `PLAY RECAP`, the exit code. The **words** for outcomes and counters are chosen according to what is running, so that every number answers a question the operator asks about that tool.

The recipe:

1. List what the operator wants to know after a run of this specific tool.
2. One counter per answer, named with the tool's vocabulary.
3. Map each counter to a palette color: green = desired state, yellow = something changes or will change, cyan = not applicable, bright red = unreachable, red = wrong or failed.
4. Keep a single counter that proves idempotence: the changes counter, which must be 0 on the second run, whatever its name.
5. A counter that can never go above 0 for this tool does not appear.

| What is running | Adapted recap |
|---|---|
| Read-only diagnostic | `doctor : ok=11  unreachable=0  failed=4  skipped=0` |
| Terraform plan / apply | `terraform : checked=3  add=1  change=0  destroy=0  applied=1  failed=0` |
| Helm deployment | `helm : installed=1  upgraded=2  unchanged=3  failed=0` |
| Test suite | `tests : passed=42  failed=1  skipped=3` |

Per-line outcomes follow the same logic: `to add:`, `applied:`, `upgraded:`, `passed:` when these words describe what happened better than `ok:` or `changed:`.

The exit code is the machine interface: non-zero if `failed` or `unreachable`. **`skipped` never causes a failure**: not applicable is not wrong.

Provide a `doctor` target that does not stop at the first problem: learning everything in one pass is its whole point. All the other targets stop at the first one.
