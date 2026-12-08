# Glance — one team homepage: feeds, server stats and Docker status on a single page

Glance is a self-hosted dashboard that puts everything a small team checks every day on one page: RSS feeds, subreddit and Hacker News posts, weather, YouTube uploads, Twitch channels, market prices, Docker container status and server stats. One YAML file describes the whole page. It ships as a single Go binary under 20 MB or a Docker image, with no database.

- Source: https://github.com/glanceapp/glance (38,532 stars, AGPL-3.0, checked 2026-12-08)
- License note: AGPL-3.0. Selling installs is fine: we install the unmodified upstream on the client's own machine. If we ever modify the code and hand that version to a client, the modified source goes with it.

## Status: TESTED on my box, 2026-12-08
v0.8.8 linux-amd64 binary (15.8 MB, no Docker, no database). Download, unpack and first page answering HTTP 200 took about 11 s on the test box, most of it the 6.4 MB download. Idle memory about 16.5 MB RSS with a server-stats and a monitor widget. Config used: one page, local server stats, one HTTP monitor.

## Why this one matters now

The current cut is small teams that already have a server. Those teams already run things, but nobody looks at them in one place. Glance is the cheapest visible win in the whole catalogue: it costs almost no RAM, it takes minutes, and the client sees it every day. It is the "front door" add-on that makes the rest of the stack feel like one product instead of five installs.

## What the official docs say

From the repo README, the recommended Docker Compose install:

```bash
mkdir glance && cd glance && curl -sL https://github.com/glanceapp/docker-compose-template/archive/refs/heads/main.tar.gz | tar -xzf - --strip-components 2
docker compose up -d
```

Or by hand, one service:

```yaml
services:
  glance:
    container_name: glance
    image: glanceapp/glance
    restart: unless-stopped
    volumes:
      - ./config:/app/config
    ports:
      - 8080:8080
```

The whole page is one YAML file (`config/glance.yml`). Pages contain columns, columns contain widgets. A starting template ships in the repo at `docs/glance.yml`. Widgets include RSS, Reddit, Hacker News, weather, YouTube uploads, Twitch, markets, Docker container status, server stats, and custom API / iframe / HTML widgets. Pages load in about a second uncached, and data is only fetched when the page loads — nothing updates in the background, a refresh pulls fresh data.

Two things the README does not spell out that matter for a paid install:

- There is no login screen in the README. Treat the port as public: whoever can reach it sees every widget, including server stats and container names. Put it behind the same reverse proxy and HTTPS as the rest of the stack, or keep it on the internal network only.
- The page does not auto-refresh. If a client expects a live monitoring screen, say so up front: Glance is a start page you glance at, not a live monitor. Live alerting is what Gatus is for.

## What to check on a real install (before this becomes a paid service)

1. Does it start on a 1 vCPU / 1 GB box next to the three setups, and how much memory does it use at idle?
2. Docker status widget: does it see the host Docker socket, and what has to be mounted for it to list containers?
3. Server stats widget: what does it show on a plain VPS, and is any of it misleading on a shared host?
4. HTTPS: does it sit behind the same reverse proxy as Gitea, and does the client reach it without a port number?
5. First-load template for a small team: their RSS sources, their server stats, their Docker containers, one markets widget — what does the YAML look like, and how long does it take to write?
6. Confirm how login/auth works in the version installed. If there is built-in username/password auth, document it; if not, document the reverse-proxy rule that keeps it private.

## If this becomes a paid setup

- Buyer: any small team that already has a server — the new cut. It is a near-zero-cost add-on to an install they already paid for, and the natural first thing to show a team that has never seen their own server in one place.
- Sell: bundled into the office set as "your team gets a homepage", or as a standalone add-on. Price not set yet — set it after the first real install. The pitch is one line: everything your team checks every day, on one page, on your own server.
