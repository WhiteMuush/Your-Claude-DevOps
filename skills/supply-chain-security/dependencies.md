# What comes in

| Source | Rule |
|---|---|
| Libraries | Lock file in Git, install in frozen mode: `npm ci`, `pip install --require-hashes`, `uv sync --locked` |
| New versions | Renovate or Dependabot, with a delay of a few days: most malicious packages are found quickly |
| Install scripts | Off by default. Recent npm and pnpm block them: allow them package by package |
| Internal packages | Reserved scope or registry, against dependency confusion |
| Actions and CI components | Full commit, see `github-actions-expert` |
| Base images | Digest, from a registry you control |
| Tools downloaded in CI | Fixed version and checksum. Never `curl ... \| bash` on a moving address |

A new dependency is a decision: is it maintained, how many others does it bring, is the name exactly right?
