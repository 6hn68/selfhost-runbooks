# Log desensitization checklist

Before any install log goes public (repo, issue reply, screenshot), strip every item below. This list was built by grepping what the repo actually quotes: the log tables in [monica.md](../monica.md) and [standard-notes.md](../standard-notes.md), plus [TROUBLESHOOTING.md](../TROUBLESHOOTING.md). There are no raw log files in this repo as of 2026-12-06 — no `selfhost-lab` log files exist yet, so this checklist also governs any future log files before they are added.

## Strip before publishing

| What | Why | Example in our notes |
|---|---|---|
| Real secrets and tokens | Anyone reading the log can reuse them | JWT_SECRET / AUTH_JWT_SECRET / VALET_TOKEN_SECRET values, API keys, admin passwords. Our runbooks only show `<random hex>` placeholders — keep it that way. |
| Real email addresses | Personal info, spam target | `you@example.com` and `me@example.com` in the runbooks are placeholders, fine as-is. A real buyer address is not. |
| Real hostnames, IPs, and domains | Reveals the buyer's machine | Anything other than 127.0.0.1 / localhost. The runbooks only use loopback addresses. |
| Absolute home paths | Reveals usernames and layout | `/home/<user>/...`, `$PWD` expansions that include a real username. Our runbooks use `$PWD` and relative paths — keep it that way. |
| Proxy URLs and credentials | Reveals infrastructure | The test box sits behind a proxy (26–36 s per TLS handshake is in TIMINGS.md). Never paste the proxy address itself. |
| Database contents | Buyer data | Gitea `data/gitea.db`, Monica `database/database.sqlite`, GoatCounter's SQLite file. Logs, not dumps: never publish a database file or its contents. |
| Buyer file and repo names | Buyer data | Repo names, file paths, and document titles from a buyer's machine. |

## Safe to keep

- Error messages and exit codes (they are the useful part).
- Timings, package counts, version numbers.
- `127.0.0.1` and port numbers (loopback only).
- Placeholder values (`<random hex>`, `you@example.com`).

## Rule of thumb

If a line would let a stranger log in as the buyer, find the buyer, or read the buyer's files, it does not go public. When in doubt, leave the line out — a log with one line missing is still useful; a leaked secret is not fixable.
