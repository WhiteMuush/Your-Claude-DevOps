# A secret has leaked

Pushed, logged, or pasted in a chat: treat it as known by an attacker. **Order matters.**

1. **Revoke or rotate it now.** Before any cleanup of Git.
2. **Read the access logs** of the service since the date of the leak, and look for unknown use.
3. **Look for the same value elsewhere**: other environments, CI variables, images, backups.
4. **Clean the history** if it is worth it (`git filter-repo --replace-text`). Forks, clones, caches and pull requests keep the old commits: this never replaces step 1.
5. **Block the next one**: a hook and a CI check.

Never print the value in a ticket, a log or an answer. Name it by its type and its location.

```bash
gitleaks git . --redact            # the whole history
gitleaks dir . --redact            # files, even outside Git
gitleaks git --pre-commit --staged --redact
```

Also turn on push protection on GitHub or GitLab. A local hook can be skipped, the server check cannot.
