# Problems I hit, and the fix for each

Collected from the runbooks in this repo. Each line is something that actually broke on the test box.

## llama.cpp

- **"Latest" release has no Linux files.** The newest tagged release page had no binaries attached. Use a numbered build: `llama-bNNNNN-bin-ubuntu-x64.tar.gz`.
- **Local curl hangs or returns proxy errors.** An `http_proxy` variable sends even 127.0.0.1 requests to the proxy. Use `curl --noproxy '*'` or set `NO_PROXY=127.0.0.1`.
- **Anyone on the network can use the server.** No auth by default. Bind to 127.0.0.1, add `--api-key`, or put a login in front.

## Gitea

- **"is not supposed to be run as root".** Run it as a normal user; the data folder must be writable by that user.
- **"could not lock config file".** `GIT_CONFIG_GLOBAL` points somewhere the Gitea user can't write. Point it at a file inside Gitea's own folder.
- **Backups.** `gitea dump` makes one archive of data + config. Run it nightly.

## Monica

- **Composer: `curl error 28 ... after 10000 ms`.** Composer's 10 s connect timeout dies on a slow link. Raise `CURLOPT_CONNECTTIMEOUT` in Composer's CurlDownloader, or install from a faster network.
- **Platform check fails on `ext-intl`.** `--ignore-platform-req=ext-intl` gets the install through; use a PHP with intl for production.
- **`/login` errors with missing `manifest.json`.** Build the front end: `npm install --legacy-peer-deps && npx vite build`. npm works in place of yarn.
- **Self-hosted install shows paid-plan limits.** Set `MONICA_SELF_HOSTED=true` in `.env`.
- **Links drop to http behind a TLS proxy.** Set `APP_URL` to the https address and trust the proxy.

## Standard Notes (npm home-server)

- **`ETARGET` on `@standardnotes/...` packages.** The package pins sub-package versions that were never published, across 1.22.x-1.23.x. Add npm `overrides` pointing each missing one at the newest published version (list in standard-notes.md).
- **`EBADPLATFORM` for a cbor-extract arm64 package on x64.** `npm install --force`.
- **"Environment variable AUTH_JWT_SECRET not set" (and others).** Needs JWT_SECRET, AUTH_JWT_SECRET, AUTH_SERVER_ENCRYPTION_SERVER_KEY, ENCRYPTION_SERVER_KEY, PSEUDO_KEY_PARAMS_KEY, VALET_TOKEN_SECRET, REDIS_URL. Generate each with `openssl rand -hex 32`.
- **Endless ioredis `ENOTFOUND`.** Home-server mode still needs Redis. Run one on 127.0.0.1.
- **`/admin` open to anyone.** Set `ADMIN_KEY`.

## ONLYOFFICE, Bitwarden Lite, Netdata

Docker-only officially, not tested on this Docker-less box. No made-up fixes here until they are tested.

---

Stuck on one of these on your own server? I'll fix or set it up over a screen share: https://6hn68.gumroad.com/l/ooydy
