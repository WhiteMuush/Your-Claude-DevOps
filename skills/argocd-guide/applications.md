# Applications and projects

## Application

Template: `templates/application.yaml`.

| Environment | Automated | `prune` | Protection |
|---|---|---|---|
| Development | yes | yes | none |
| Production | yes, when `main` is protected and reviewed | no, delete by hand | sync window and review of the overlay |

- **`prune: true` deletes what leaves Git.** A renamed folder becomes an outage. Protect volumes and namespaces with the annotation `argocd.argoproj.io/sync-options: Prune=false,Delete=false`.
- **`resources-finalizer.argocd.argoproj.io`** deletes the workloads with the Application. Useful on review environments, dangerous in production.
- The CI writes the new image digest in the GitOps repository. It never needs access to the cluster.

## Project: the real boundary

Template: `templates/project.yaml`.

The `default` project allows every repository and every namespace. Empty it, and give each team its own.

## Many applications

Template: `templates/applicationset.yaml`.

A generator that returns less than expected deletes Applications. In production, set `spec.syncPolicy.applicationsSync: create-update`. App of apps remains the simple choice to start one cluster.
