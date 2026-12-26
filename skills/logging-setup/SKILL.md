---
name: logging-setup
description: Logs of scripts, services and pipelines. Use for output format, levels, secrets in logs, rotation, retention, journald, structured logs. Triggers on "logs", "logging", "journald", "logrotate", "no_log", "log aggregation".
---

# Logs

- The process writes to stdout or stderr. The platform owns the file and its rotation, not the application.
- ERROR only if someone must act now. WARN is for tomorrow, INFO for an investigation, DEBUG is off in production.
- Log an error once, where it is handled.
- **Filter secrets when writing, not in the collector.** Allow known fields, never log a whole request or object, no `Authorization` or `Cookie` header, no query string, an identifier rather than an email.
- A secret that was logged is compromised: `../secrets-management/leak.md`.
- UTC timestamps, one line per event, a correlation identifier (`trace_id` when there is a tracer).
- Logging never blocks the application.

| Task | Read |
|---|---|
| Console output of a script | `../makefile-builder/output-contract.md` |
| Where to write, log file, logrotate, retention | `destination.md` |
| Choose or fix the levels | `levels.md` |
| Ansible, journald, CI logs | `technologies.md` |
| JSON logs, collector, containers | `collecte.md` |
