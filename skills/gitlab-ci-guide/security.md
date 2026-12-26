# OIDC and scanners

## Cloud access without stored keys

```yaml
deploy:aws:
  id_tokens:
    AWS_TOKEN: { aud: "https://gitlab.example.com" }
  script: ./scripts/assume-role-and-deploy.sh
```

On the cloud side, limit the trust to the project and to the protected branch (`sub` claim). A trust on the whole instance gives every project the role.

Variables that remain: masked, hidden and protected, limited to one environment. `echo`, `set -x` or `CI_DEBUG_TRACE` can still leak them.

## Security templates

```yaml
include:
  - template: Jobs/SAST.gitlab-ci.yml
  - template: Jobs/Secret-Detection.gitlab-ci.yml
  - template: Jobs/Dependency-Scanning.v2.gitlab-ci.yml
  - template: Jobs/Container-Scanning.gitlab-ci.yml
```

These jobs report and do not block (`allow_failure: true`). Blocking needs a merge request approval policy or your own job: see `devsecops-pipeline`. The dependency template without `v2` uses Gemnasium, which is deprecated. Some scanners depend on the GitLab tier.
