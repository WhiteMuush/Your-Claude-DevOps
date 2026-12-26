---
name: bash-script-builder
description: Shell scripts for infrastructure. Use for functions and files, stdout and stderr, idempotence, guardrails on risky operations, shellcheck. Triggers on "bash script", "shell script", ".sh", "shellcheck", "deployment script".
---

# Bash scripts for infrastructure

- All code in functions, `main "$@"` at the end. `main` reads like a table of contents.
- Look for an existing `lib.sh` before writing a helper.
- **stdout is for data, stderr for everything else.** In a function called through `$(...)`, a log on stdout ends up in the value, and changes to global variables are lost.
- **Prove the new access before removing the old one**: network filter, login method, key.
- Idempotence is proven by running the script twice.
- Exit code: 0 if compliant, non-zero otherwise, also when the user refuses. Ask for confirmation once, with the full list.
- `shellcheck -x` passes.

| Task | Read |
|---|---|
| New script, or split a long one | `structure.md` |
| It cuts an access, a network or a service | `safety.md` |
| Odd behavior, shellcheck warning, Makefile variables | `pitfalls.md` |
| It prints a report for an operator | `../makefile-builder/output-contract.md` |
| It writes a log file | `../logging-setup/destination.md` |
