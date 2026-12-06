# VPS image pitfall matrix

Three known pitfalls, taken from our own install logs ([TROUBLESHOOTING.md](../TROUBLESHOOTING.md), [gitea.md](../gitea.md), [monica.md](../monica.md), [standard-notes.md](../standard-notes.md)).

Honest note first: our logs name no VPS vendor. Nobody has recorded which vendor's default image caused which extra step. So this matrix does not claim "Vendor X's image does Y". Each row is a real step a bare default image forced us to do by hand, with the evidence. Vendor-specific rows stay empty until someone records them on a real vendor box.

| # | Extra step a bare image forces | Which install | Evidence |
|---|---|---|---|
| 1 | Create a normal user before starting anything — default images log you in as root, and Gitea refuses to run as root | Gitea | gitea.md Gotchas: "Gitea exits with 'is not supposed to be run as root'"; TROUBLESHOOTING.md, Gitea section |
| 2 | Build Redis from source (about 2 min) — the box had no Redis package, and Standard Notes will not start without one | Standard Notes | standard-notes.md log, step 9–10: "Endless ioredis ENOTFOUND" until Redis 7.2.7 was built from source |
| 3 | Raise Composer's 10-second connect timeout (or move to a faster network) — on a slow link `composer install` dies before any package lands | Monica | monica.md log, steps 1–3: `curl error 28 ... after 10000 ms`, fixed by raising CURLOPT_CONNECTTIMEOUT to 120 |

## What to record next time

When an install runs on a named vendor's box, add a row: vendor + image name → which step above (or a new one) it forced, and what the image was missing. Three such rows from three different vendors is when this file earns the "matrix" name.
