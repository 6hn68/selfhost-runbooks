# Gitea keyword → runbook mapping (DRAFT)

Draft, for building issue-reply drafts only. One keyword so far; add more the same way: exact error text → the runbook paragraph that answers it → a short draft reply a human checks before sending.

## 1. "is not supposed to be run as root"

- Where it comes from: starting Gitea as root. Gitea refuses on purpose.
- Runbook paragraph: [gitea.md](../gitea.md), Gotchas — "Gitea exits with 'is not supposed to be run as root'. Run it as a normal user (create one, or `setpriv --reuid=<uid> --regid=<gid> --clear-groups`). The data folder must be writable by that user."
- Also in: [TROUBLESHOOTING.md](../TROUBLESHOOTING.md) (Gitea section) and [errors.json](../errors.json) (entry 3).
- Draft reply (human to check before sending): "Ran into the same thing on a fresh box. Gitea won't start as root — I run it as a normal user and make sure the data folder is writable by that user. `setpriv --reuid=<uid> --regid=<gid> --clear-groups` works if you don't want to create a user."
- Do not add: no buy link, no service pitch in the first reply. Answer first, mention the runbook only if they ask for more.
