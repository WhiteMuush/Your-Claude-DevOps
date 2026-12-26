# Roles and tasks

## Role

```yaml
---
# roles/nginx/tasks/main.yml
- name: Install nginx
  ansible.builtin.package:
    name: nginx
    state: present
  become: true

- name: Write the configuration
  ansible.builtin.template:
    src: nginx.conf.j2
    dest: /etc/nginx/nginx.conf
    owner: root
    group: root
    mode: "0644"
    validate: nginx -t -c %s
  become: true
  notify: Reload nginx

- name: Start nginx now and at boot
  ansible.builtin.service:
    name: nginx
    state: started
    enabled: true
  become: true
```

```yaml
---
# roles/nginx/handlers/main.yml
- name: Reload nginx
  ansible.builtin.service:
    name: nginx
    state: reloaded
  become: true
```

- Role variables start with the role name (`nginx_port`), with a default in `defaults/`. `vars/` is nearly impossible to override.
- `validate` refuses a broken file before it replaces the good one.
- Facts: `ansible_facts['distribution']`, not `ansible_distribution`. The short form is on its way out.
- A machine without Python fails while facts are gathered, before `pre_tasks`. Bootstrap in a first play with `gather_facts: false` and `ansible.builtin.raw`.

## Commands that are not modules

```yaml
---
- name: Read the cluster state
  ansible.builtin.command: pg_lsclusters --no-header
  register: db_clusters
  changed_when: false
  check_mode: false

- name: Initialize the database
  ansible.builtin.command:
    cmd: /usr/local/bin/init-db
    creates: /var/lib/app/.initialized
  become: true
```

Look for a module first. With `command`, always say what `changed` means. Use `shell` only for a pipe, with `set -o pipefail` and `executable: /bin/bash`.

## Traps

| Trap | Fix |
|---|---|
| `state: latest` | Upgrades by surprise. `present`, or a pinned version |
| `ignore_errors: true` | `failed_when` with the exact accepted case, or `block` / `rescue` |
| Handler lost after a failure | `--force-handlers`, or `meta: flush_handlers` before a check |
| `when: my_var` with a string | Conditions must be booleans: `my_var \| bool`, `my_list \| length > 0` |
| `mode: 644` | Read as a number. Always `"0644"` |
| Trusting `--check` alone | `command` and tasks that depend on a previous change are not simulated |
