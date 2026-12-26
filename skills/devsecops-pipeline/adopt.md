# Start on an existing project

1. Run everything without blocking, and count.
2. Block only what is new: `semgrep scan --baseline-commit "$(git merge-base origin/main HEAD)"`.
3. Fix the old findings by group: one base image update often removes most of them.
4. Lower the thresholds step by step.

Blocking hundreds of old findings on the first day teaches the team to skip the check.
