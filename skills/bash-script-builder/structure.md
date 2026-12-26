# Structure of a script

**Non-negotiable rule: no business code at file level.** Each step is a function named after what it guarantees (`ensure_role`, `check_token`), and the script ends with `main "$@"`.

At file level, only these remain:

1. the shebang and `set -euo pipefail`;
2. the `source` of the libraries;
3. the validation of input variables and the `readonly` declarations;
4. the function definitions;
5. the `main "$@"` call.

`main` reads like a table of contents: a series of function calls, with no logic.

**Reuse before writing.** Before coding a helper (log, report, recap, reading a token), look for the library already present in the repository (`lib.sh`, `scripts/*/lib.sh`) and source it. Never redefine a helper that already exists.

**Split into files** as soon as one of these cases comes up:

| Case | Split |
|---|---|
| The script goes beyond about 150 lines | One file per group of functions, sourced by the main script |
| It covers distinct features (identity, network, CI...) | One script per feature, each with its own `main` |
| Several scripts need the same helper | The helper goes into the shared library |

Each sourced file gets its `# shellcheck source=path` above the `source`. If a Makefile exists, each feature script has its own target.

**Pitfall specific to functions: the subshell.** A function called through `$(...)` runs in a subshell. The counters and global variables it modifies are lost on return. A function that updates state (recap, counters) is called directly and writes to a global variable; it is never captured.
