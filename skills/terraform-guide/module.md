# Layout and modules

## Layout

```
environments/
  prod/      main.tf  backend.tf  versions.tf  terraform.tfvars
  staging/
modules/
  web-app/   main.tf  variables.tf  outputs.tf  versions.tf  tests/
```

One state per environment and per lifecycle (network, data, application). A small state gives a fast plan and a small blast radius. Workspaces share one backend and one set of rights: keep them for short-lived copies, not for production.

## Module

Template: `templates/module.tf`.

- A module declares its provider needs, never a `provider` block.
- A block on one line holds one argument only. `{ type = string; default = "x" }` is not valid HCL.
- `for_each` on stable keys, not `count` on a list: removing the first element with `count` recreates all the others.
- azurerm 5 no longer registers resource providers by default. Register them, or set `resource_provider_registrations`.
