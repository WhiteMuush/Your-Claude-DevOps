# Destination, log file, rotation

## Decide the destination before the format

The first question is not "which format" but **who owns the log file**.

| Execution context | The process writes to | Who handles rotation |
|---|---|---|
| Container | stdout / stderr, nothing else | The runtime |
| systemd service | stdout / stderr | journald |
| Cron or one-shot script | stdout / stderr, redirected by the caller | The caller or logrotate |
| Legacy binary that cannot be modified | Its own file | logrotate |

**Rule:** an application under an orchestrator does not open a file and does not manage its rotation. The stream contract is the one from `bash-script-builder`: stdout for data, stderr for diagnostics. A log is a diagnostic.

### Keeping a file record of a run

The file is **opt-in** (`LOG_FILE=path`), never imposed by default. Good practice:

| Practice | Reason |
|---|---|
| Open in **append** mode | Truncation erases the history, including the run that just failed |
| **Timestamp** in the file, not on screen | The screen is read live, the file is correlated with an incident |
| **Strip ANSI codes** | Otherwise unreadable and painful to grep |
| **Run header**: UTC date, script, PID | Separates executions and serves as a correlation identifier |
| **`umask 077`, permissions 600** | The log names resources, accounts, addresses |
| **Create the parent directory** | Otherwise it fails on the path supplied by the user |
| **Drain before exiting** | With `tee`, the end of the run is missing if the shell exits before the sinks |
| **Chain the EXIT trap** | Bash keeps only one: the next one silently overwrites the previous one |

The file receives both streams, but **stdout and stderr stay separate** on screen. And this does not remove the need for rotation, see section 4.

## Rotation and retention

| Decision | Reasonable starting value |
|---|---|
| Max file size | 100 MB |
| Number of files kept | 5 to 10 |
| Hot retention (fast search) | 7 to 15 days |
| Cold retention (archive) | 90 days, more if legally required |
| Compression | Yes, except on the current file |

`logrotate` trap: **`copytruncate` loses the lines written between the copy and the truncation**, and fixes nothing if the process keeps the descriptor open. Prefer a reopen signal (`postrotate` with `kill -HUP` or `systemctl reload`), and keep `copytruncate` only if the process cannot reopen its file.
