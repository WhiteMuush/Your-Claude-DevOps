---
name: terraform-guide
description: Terraform and OpenTofu code, modules and state. Use for plans, backends, locking, imports, refactoring, providers, drift, tests. Triggers on "Terraform", "OpenTofu", ".tf", "tfstate", "terraform plan", "HCL".
---

# Terraform and OpenTofu

Check which one the project uses: recent features differ.

```bash
terraform init && terraform fmt -recursive && terraform validate
terraform plan -out=tfplan
terraform show -json tfplan | jq -r '.resource_changes[] | select(.change.actions != ["no-op"]) | "\(.change.actions | join("+")) \(.address)"'
terraform apply tfplan
```

- **Read each `delete`** before applying: a replaced resource loses its data.
- `init -upgrade` and `-target` only on purpose. To remove an environment: `plan -destroy -out=tfplan`, review, apply.
- The state and the plan hold secrets in clear text, even with `sensitive = true`.
- One state per environment. Workspaces are not for production.
- `for_each` on stable keys, not `count` on a list. `moved`, `import` and `removed` blocks, not `state mv`.
- One line, one argument: `{ type = string; default = "x" }` is not valid.

| Task | Read |
|---|---|
| Write a module or a project | `module.md`, copy `templates/module.tf` |
| Backend, lock, import, refactor, secrets in the state | `state.md`, copy `templates/backend-s3.tf` |
| Pipeline, drift | `ci.md` |

Check: `tflint --recursive`, `trivy config .`, `terraform test`.
