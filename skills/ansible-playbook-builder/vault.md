# Secrets with Ansible

`ansible-vault encrypt inventories/production/group_vars/all/vault.yml`, and in `vars.yml`: `db_password: "{{ vault_db_password }}"`, so that a search finds where a value comes from.

- `no_log: true` on each task that handles one, and mind `--diff`: it prints templates.
- One vault password per environment (`--vault-id prod@prompt`).
- In CI, read the password from a script or a file, never from an argument.
- For several teams, use a secret manager: `secrets-management`.
