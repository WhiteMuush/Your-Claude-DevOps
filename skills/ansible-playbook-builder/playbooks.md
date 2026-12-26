# Playbooks and layout

## Layout

```
ansible.cfg   requirements.yml   site.yml
inventories/
  production/
    hosts.yml
    group_vars/all/vars.yml      # clear text, refers to vault_* names
    group_vars/all/vault.yml     # encrypted
    group_vars/web.yml
  staging/
roles/nginx/{defaults,tasks,handlers,templates,meta,molecule}/
```

One inventory folder per environment, and no default inventory in `ansible.cfg`: the target must be typed each time. For cloud machines, use a dynamic inventory plugin.

Template: `templates/ansible.cfg`.

## Playbook

```yaml
---
- name: Configure the web servers
  hosts: web
  serial: ["1", "25%"]
  max_fail_percentage: 0
  roles:
    - role: nginx
  post_tasks:
    - name: Check that the site answers
      ansible.builtin.uri:
        url: "https://{{ inventory_hostname }}/health"
        status_code: 200
      delegate_to: localhost
      register: site_health
      until: site_health.status == 200
      retries: 5
      delay: 3
```

`serial: ["1", "25%"]` tries one machine, then a quarter at a time. `max_fail_percentage: 0` stops at the first failure.
