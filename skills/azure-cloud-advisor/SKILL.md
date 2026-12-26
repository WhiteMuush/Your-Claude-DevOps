---
name: azure-cloud-advisor
description: Azure architecture and deployment choices. Use to pick between App Service, Container Apps, Functions and AKS, for managed identities, private networking, costs. Triggers on "Azure", "Container Apps", "App Service", "Azure Functions", "AKS", "az cli".
---

# Azure

Ask first: type of load, traffic, where the data must live, budget, and whether the team runs Kubernetes already. Never quote a price or a SKU from memory.

| Need | Service |
|---|---|
| Web application, no container habits | App Service |
| Containers, variable traffic, scale to zero | Container Apps |
| Short code started by an event | Functions, **Flex Consumption** |
| Operators, custom network, many teams | AKS |
| Legacy, full control of the system | Virtual machines |

- Managed identity everywhere, OIDC from the CI, no stored key.
- A Private Endpoint does not close the public door: also set `publicNetworkAccess: Disabled`.
- Retiring on 30 September 2028: Linux Consumption plan, Azure Cache for Redis. Use Flex Consumption and Azure Managed Redis.

| Task | Read |
|---|---|
| Deploy on Container Apps with the CLI | `container-apps.md` |
| Identity, network, reliability, cost, checklist | `production.md` |

Production goes through code: `terraform-guide`.
