# Delivery and rotation

## Give it to the application

- **A mounted file** rather than an environment variable: variables show up in crash reports, child processes and `docker inspect`.
- A file is updated without a restart, except with `subPath`. A variable needs one.
- Never as a command argument, visible in `ps`.
- Base64 is an encoding, not a protection.

## Rotate without an outage

1. Create the second credential while the first one still works.
2. Deploy it everywhere.
3. Check in the logs that the old one is no longer used.
4. Remove the old one.

Rehearse this before the day of the leak. Short-lived credentials from Vault or OpenBao, or IAM database authentication, remove the problem.

## Checklist

- [ ] No long-lived cloud key in CI
- [ ] One secret per application and per environment
- [ ] Each secret has an owner and a known rotation procedure
- [ ] Secret detection on push and in CI
- [ ] Production secrets unreadable from development
