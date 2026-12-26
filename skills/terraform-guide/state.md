# State

Template: `templates/backend-s3.tf`.

`use_lockfile` needs Terraform 1.10 or later and replaces the DynamoDB table, now deprecated. On Azure: `backend "azurerm"` with `use_azuread_auth = true`. Turn on versioning of the bucket: it is the backup.

**The state holds secrets in clear text**, even with `sensitive = true`, which only hides the display. Limit who reads it. For new code, use `ephemeral` values and write-only arguments (`*_wo`), which stay out of the state.

Change the state with code, visible in the plan and in the review, rather than with `state mv`, `state rm` and `import`:

```hcl
moved {
  from = azurerm_service_plan.main
  to   = azurerm_service_plan.this
}

import {
  to = azurerm_resource_group.legacy
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/legacy"
}

removed {
  from = azurerm_storage_account.old
  lifecycle {
    destroy = false
  }
}
```

A lock left by a dead run: check that nobody is applying, then `terraform force-unlock <id>`. Copy the state first (`terraform state pull > backup.tfstate`).
