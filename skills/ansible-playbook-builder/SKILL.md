---
name: ansible-playbook-builder
description: Ansible playbooks, roles and inventories. Use for idempotent tasks, handlers, variables, Vault, rolling updates, Molecule tests, ansible-lint. Triggers on "Ansible", "playbook", "ansible-playbook", "Ansible role", "ansible-vault".
---

# Ansible

- Module first, `command` or `shell` last, and then always with `changed_when`.
- Full module names: `ansible.builtin.service`. Facts: `ansible_facts['distribution']`.
- `mode: "0644"` in quotes. `state: present`, not `latest`.
- `become: true` on the tasks that need it, `no_log: true` on those that handle a secret.
- No default inventory: the target is typed each time.
- Done means: `ansible-lint --profile production` passes, and a second run gives `changed=0`.

| Task | Read |
|---|---|
| Inventory, folders, rolling update | `playbooks.md`, copy `templates/ansible.cfg` |
| Write or fix a role | `roles.md` |
| Encrypted variables | `vault.md` |

Test on staging: `ansible-playbook -i inventories/staging site.yml --check --diff --limit web01`. `--check` does not simulate `command`. Role tests: `molecule test`, drivers from `molecule-plugins[docker]`.
