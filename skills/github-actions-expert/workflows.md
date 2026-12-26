# CI, deployment and reuse

## Base workflow

Template: `templates/ci.yml`.

- `permissions: {}` at the top, then each job asks for what it needs.
- **Pin every action to a full commit**, with the version as a comment. In March 2026, 76 of the 77 tags of `trivy-action` were moved to a credential stealer: workflows pinned to a commit did not follow them. Dependabot or Renovate keeps the pins current, with a delay of a few days on new releases.
- Find the commit: `git ls-remote --tags https://github.com/actions/cache 'v6*'`. For an annotated tag, take the `^{}` line.
- `timeout-minutes` always: the default is 6 hours.

## Deploy

Template: `templates/deploy.yml`.

- **Never cancel a running deployment.** `cancel-in-progress: true` belongs to CI only.
- `environment` carries the reviewers, the allowed branches and the secrets of production.
- OIDC replaces stored cloud keys. Limit the cloud role to `repo:org/app:environment:production`, not to `repo:org/*`.

## Reuse

Template: `templates/reusable-deploy.yml`.

Pass secrets by name. `secrets: inherit` hands over all of them. For steps shared inside one repository, a composite action is simpler.
