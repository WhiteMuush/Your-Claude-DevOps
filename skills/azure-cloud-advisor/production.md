# Azure in production

## Identity and secrets

- Managed identity everywhere Azure talks to Azure. No password, no key to rotate.
- Azure SQL: `Authentication=Active Directory Default` in the connection string, with a database user made for the identity.
- Remaining secrets in Key Vault, with Azure RBAC, purge protection, and a reference from the application (`@Microsoft.KeyVault(SecretUri=...)` on App Service).
- CI: workload identity federation (OIDC), never a client secret.
- Roles on a resource or a resource group. `Contributor` on the subscription is almost never needed.

## Network

- Private Endpoint **and** `publicNetworkAccess: Disabled` on databases, storage and Key Vault. The endpoint alone leaves the public door open.
- Private Endpoint needs its private DNS zone linked to the network. A name that still resolves to a public address is the first thing to check.
- Front Door or Application Gateway with WAF in front of public applications, and the origin locked to it.

## Reliability and cost

- Availability zones first. A second region only when the business needs it, and tested.
- A backup counts once a restore has been tried.
- One Log Analytics workspace per environment, with a daily cap and short retention: logs are often the surprise on the bill.
- Budget with an alert on each subscription, and owner and environment tags enforced by Azure Policy.
- Order of savings: delete what is unused, resize (`az advisor recommendation list --category Cost`), stop development at night, then commit with reservations.

## Before production

- [ ] No secret in application settings, managed identities in place
- [ ] No database, storage or vault reachable from the internet
- [ ] Zones, backup and a tested restore
- [ ] Alerts on errors, latency, saturation and budget
- [ ] Defender for Cloud on, recommendations read
- [ ] Everything described in code
