# Ente — encrypted photo backup on your own server

Ente Photos is a Google Photos alternative where every photo is end-to-end encrypted before it leaves your phone. Same server also runs Ente Auth (2FA codes) and Ente Locker (documents). You hold the keys; the server never sees a readable photo.

- Source: https://github.com/ente-io/ente (30,800 stars, AGPL-3.0, checked 2026-12-05)
- Official hosted plan exists (10 GB free, then paid). This page is the self-host route.
- License note: AGPL-3.0. Selling installs is fine; if you change the server code and run it for others, you must share the changed source.

## Status: handbook written from official docs, NOT yet tested on my box

My test box has no Docker, and Ente's server ("museum") runs as a Docker image. I have not run the steps below end to end. Do not sell this as tested until someone runs it on a real install and fills in the timings.

## What the official docs say

From `server/README.md` in the repo:

```bash
git clone https://github.com/ente-io/ente
cd ente/server
docker compose up --build
curl http://localhost:8080/ping   # should answer pong
```

- Pre-built Docker images exist too; see `server/docs/quickstart.md` in the repo.
- Production setup (domain, storage backend, SMTP) is in `server/RUNNING.md`.
- The server is one statically compiled Go binary ("museum") plus Postgres. Official production machines run it as a systemd service on vanilla Ubuntu with Docker installed.

## What to check on a real install (before this becomes a paid service)

1. Does `docker compose up --build` finish on a 2 vCPU / 4 GB box, and how long?
2. Where do photos actually land — local disk or S3-compatible storage — and how big does the disk need to be?
3. Phone app pointed at a custom server: does login + first upload work, and does face search still work?
4. Backup story: Postgres dump + photo store, restore tested once.
5. Ente's own warning: they currently do not prioritize support questions about self-hosting. If the install fights back, the fix comes from the repo's Discussions/Discord, not from Ente support.

## If this becomes a paid setup

- Buyer: anyone paying Google/Apple for photo storage who wants the photos on hardware they control — photographers, families, small studios.
- Sell: one-time install on the buyer's own server or VPS, phone apps pointed at it, first upload verified. Price not set yet — set it after the first real install, anchored on the official hosted plan, not before.
