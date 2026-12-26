# Pipeline structure and traps

## Base pipeline

Template: `templates/gitlab-ci.yml`.

- `workflow:rules` avoids the double pipeline, one for the branch and one for the merge request.
- `resource_group` runs one deployment at a time. `interruptible: false` stops a new push from cutting it halfway.
- Cache speeds up and may be missing. Artifacts carry results between jobs. Never pass a build result by cache.
- Cache `.npm/`, not `node_modules/`: `npm ci` deletes that folder.

## Reuse

```yaml
include:
  - component: $CI_SERVER_FQDN/platform/components/docker-build@1.4.0
    inputs: { stage: build }
  - project: platform/ci-templates
    ref: 8f3c1e2a9b7d4c5e6f708192a3b4c5d6e7f80912
    file: /templates/deploy.yml

trigger:backend:
  trigger:
    include: backend/.gitlab-ci.yml
    strategy: mirror
  rules:
    - changes: ["backend/**/*"]
```

Pin a component to a version and an included project to a commit. `ref: main` lets another project change this pipeline without review.

## Traps

| Trap | Fix |
|---|---|
| `only` / `except` | `rules:`. The two cannot be mixed in one job |
| `rules:` without a match | The job disappears silently. Read the rules from top to bottom: the first match wins |
| Manual job that blocks the pipeline | With `rules`, a manual job is blocking unless `allow_failure: true` |
| Cleanup job skipped after a failure | `when: always` |
| Review app never removed | `environment:on_stop` and `auto_stop_in: 1 week` |
