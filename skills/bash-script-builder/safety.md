# Guardrails and idempotence

## Guardrails: prove the new path before cutting the old one

The most costly mistake in a hardening script is not a syntax bug, it is **removing the last access you have**.

Two families of operations require an explicit guardrail:

**Network filters.** Before applying an allowlist, check that the current outbound address is covered by it. Otherwise, warn and require a confirmation.

```bash
my_ip=$(curl -fsS --max-time 10 https://api.ipify.org || true)
if [[ -n "${my_ip}" && ",${ALLOWED_CIDR}," != *",${my_ip}/32,"* ]]; then
    log_warn "${my_ip} is not in the list, you will lose access"
    confirm "apply anyway?" || die "aborted"
fi
```

**Removing an authentication method.** Never disable the old one before checking that the new one is **operational**, not just created. An empty identity group, or one that is created but not attached to the resource, is not an access path.

```bash
members=$(count_members "${ADMIN_GROUP}")
[[ "${members}" -gt 0 ]] || die "admin group is empty, refusing to disable local accounts"
```

Order the steps accordingly: **establish and test the new access, then remove the old one.** Never the other way around.

## Idempotence: it is proven, not assumed

Reading the current state before writing is not enough. The classic flaw is an `if` that observes and then acts anyway:

```bash
# BROKEN: log then unconditional execution
if [[ "$(current_state)" == "enabled" ]]; then
    log_ok "already enabled"
fi
run enable-the-thing        # the API refuses: already enabled

# CORRECT
if [[ "$(current_state)" == "enabled" ]]; then
    log_ok "already enabled"
else
    run enable-the-thing
fi
```

**The check is to run the script twice in a row.** The second run must finish without error and without changing anything. Until that has been done, idempotence is an intention, not a property.

Also watch out for APIs that refuse an enable flag on a resource that is already enabled: the flag is only passed the first time, later updates only touch the attributes.
