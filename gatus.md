# Gatus — a live status page on every install, so the client sees green before they feel downtime

Gatus is a small self-hosted status page with alerting: it pings your services every minute, shows uptime and response time on a public page, and sends an alert (email, Slack, Telegram, Discord and 40+ more) the moment something fails. The point for a paid install is trust: the client gets a page that proves their services are up, and the MSP gets the alert before the client calls.

- Source: https://github.com/TwiN/gatus (13,054 stars, Apache-2.0, checked 2026-12-07)
- License note: Apache-2.0. Selling installs and hosted status pages built on it is fine.

## Status: handbook written from official docs, NOT yet tested on my box

My test box has no Docker, and Gatus ships as a Docker image (or a single Go binary). I have not run the steps below end to end. Do not sell this as tested until someone runs it on a real install and fills in the timings.

## What the official docs say

From the repo README, one Docker command:

```bash
docker run -p 8080:8080 --name gatus ghcr.io/twin/gatus:stable
```

Configuration is one YAML file (default `config/config.yaml`, or any path via `GATUS_CONFIG_PATH`). Example from the README:

```yaml
endpoints:
  - name: website
    url: "https://twin.sh/health"
    interval: 5m
    conditions:
      - "[STATUS] == 200"
      - "[BODY].status == UP"
      - "[RESPONSE_TIME] < 300"
```

It also monitors TCP, DNS, ICMP, SSH, TLS certificate expiry and domain expiry — not just HTTP — and supports endpoint groups, maintenance windows, uptime/response-time badges, and storage in memory, SQLite or Postgres so history survives restarts.

## What to check on a real install (before this becomes a paid service)

1. Does the Docker image start on a 1 vCPU / 1 GB box next to the three setups, and how much memory does it use?
2. Endpoints for the three setups: llama.cpp API health, Gitea login page, ONLYOFFICE, Standard Notes sync, Bitwarden — what URL and condition proves each one is really working, not just answering?
3. Email alert end to end: stop one service, does the alert arrive, and how fast?
4. History: restart the container — does the uptime history survive (SQLite/Postgres storage configured)?
5. Does the status page sit behind the same HTTPS setup as the rest of the office stack, and can the client see it without logging in?

## If this becomes a paid setup

- Buyer: any buyer of the three setups — it is a near-zero-cost add-on to an install they already paid for, and the MSP version is one Gatus watching all of the MSP's client installs from one page.
- Sell: bundled into every install as "your services come with a live status page", or as a standalone $39-style add-on. Price not set yet — set it after the first real install. The pitch is one line: the client sees green before they ever feel downtime.
