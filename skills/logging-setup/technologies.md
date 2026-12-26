# Ansible, systemd, CI/CD

### Ansible

The official reference doc is the appendix [Logging Ansible output](https://docs.ansible.com/projects/ansible/latest/reference_appendices/logging.html).

- `log_path` in `ansible.cfg`: a single log on the control node. The file is not rotated by default, plan for logrotate.
- `no_target_syslog` and `syslog_facility`: one log per managed machine, instead.
- **`no_log: true` on every task that handles a secret.** Beware, it does not cover `debug` output, so do not debug a playbook in production.
- `display_args_to_stdout`: adds variable values to the output, useful for telling identical tasks apart in a loop.
- Callback plugins: `log_plays` writes events to a file, `mail` notifies on failure, `profile_tasks` times tasks. Enable them via `callbacks_enabled` in `ansible.cfg`.
- The Vault password is never passed as a command-line argument, it ends up in the shell history and in the CI logs.

### systemd

- `StandardOutput=journal`, read with `journalctl -u <unit> -o json`.
- `SystemMaxUse=` in `journald.conf` caps the space used, otherwise journald takes up to 10% of the file system.

### CI/CD

- Secrets are masked by the platform only if they are declared as such. A derived value (base64-encoded, concatenated) is no longer masked.
- Do not enable maximum verbosity (Ansible `-vvv`, `set -x`, `CI_DEBUG_TRACE`) on a run that handles credentials.
- Job logs have a short retention: archive as an artifact whatever must serve a post-mortem.
