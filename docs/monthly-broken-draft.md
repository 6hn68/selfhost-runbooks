# This month's breakages — issue 1 (DRAFT)

DRAFT — first issue, written from [TROUBLESHOOTING.md](../TROUBLESHOOTING.md) and [errors.json](../errors.json). Send only after the first buyer exists. Three real errors, each with the fix that worked.

## 1. llama.cpp: the "latest" release has no Linux files

What breaks: you open the newest release page, there is no Linux binary to download.
Fix: use a numbered build instead — `llama-bNNNNN-bin-ubuntu-x64.tar.gz`. The runbook pins b12973, which still downloads fine as of 2026-12-06.

## 2. Gitea: "is not supposed to be run as root"

What breaks: Gitea exits on first start because you launched it as root.
Fix: run it as a normal user and make sure the data folder is writable by that user. `setpriv --reuid=<uid> --regid=<gid> --clear-groups` works if you do not want to create a user.

## 3. Monica: Composer dies with `curl error 28 ... after 10000 ms`

What breaks: `composer install` times out on a slow link — Composer's connect timeout is 10 seconds.
Fix: raise `CURLOPT_CONNECTTIMEOUT` in Composer's CurlDownloader (we used 120), or install from a faster network. The packages are fine; the timeout is the problem.

---

If your machine hits one of these, the fix above is the one we used. If it hits something else, reply with the error message and we will look.
