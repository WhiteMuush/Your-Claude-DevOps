# Output and lint pitfalls

## The stdout / stderr contract

**stdout carries the data, stderr carries the diagnostics.** This is not a style preference, it is what makes a script composable.

The concrete pitfall: a function that returns a value through capture, and that logs to the same place.

```bash
# BROKEN: the variable gets the logs stuck to the value
ensure_group() {
    local id; id=$(lookup "$1")
    log_ok "group '$1' found"        # goes to stdout
    printf '%s' "${id}"
}
group_id=$(ensure_group admins)       # contains the log AND the id

# CORRECT: everything that is not the return value goes to stderr
ensure_group() {
    local id; id=$(lookup "$1")
    log_ok "group '$1' found" >&2
    printf '%s' "${id}"
}
```

Simple rule: **in a function whose output is captured, stdout is reserved for the return value.** A comment above the function reminds the reviewer of this.

Corollary: the WARN and ERROR levels always go to stderr, including when the script has no return value.

## Syntax and lint pitfalls

Run `shellcheck -x` every time, and wire it into a `make lint` target. The `-x` follows sourced files, without it the shared libraries are not analyzed. Add `# shellcheck source=path/lib.sh` above each `source`.

| Pitfall | Fix |
|---|---|
| `local x="$(cmd)"` (SC2155) | Declare then assign: `local x; x="$(cmd)"` |
| `.*?` in `grep -E` or `awk` | PCRE syntax in an ERE context. Use `[^x]*` or an `awk` with a suitable `FS` |
| `sed -u` | GNU-specific, does not run on BSD or macOS |
| A single `trap ... EXIT` | Bash keeps only one. The second silently replaces the first |
| CIDR regex that validates the shape | `999.999.999.999/99` passes. Also validate the values if it matters |

On the Makefile side: variables coming from an `include` become Make variables and **win over the environment**. `VAR=x make target` has no effect, you must write `make target VAR=x`. And `$(MAKEFILE_LIST)` contains the included files, not only the Makefile.
