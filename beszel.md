# Beszel — one light page watching every server you run

Beszel is a lightweight server monitoring platform with historical data, Docker/Podman container stats, and alerts. A hub with a web panel collects from a small agent on each machine you watch: CPU, memory, disk, network, container usage, S.M.A.R.T. disk health, and network response checks, with configurable alerts through many notification services. It has multi-user support with OAuth/OIDC and automatic backups to disk or S3. There is no official cloud — the README offers no hosted plan, so self-hosting is the only way it runs, which fits how we sell.

- Source: https://github.com/henrygd/beszel, 28,061 stars, MIT, checked 2026-12-12
- License note: MIT. Selling installs, including as part of a bundle, is fine. Keep the licence notice with any redistributed copy.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-12

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes part of the delivery standard. Do not price it until one real hub has watched real machines for a few days.

## Why this one matters now

Every install we sell becomes a machine someone has to watch, and the current delivery standard (Portainer + Prometheus) is heavy for a one-server client: Prometheus alone can eat more RAM than the app it watches. Gatus covers "is it up", Netdata covers one machine deeply, but nothing in the stack gives one light page across all client machines with history and disk-health warnings. Beszel is built for exactly that shape — hub plus tiny agents — and MIT licensing means it can ship in every bundle without a licence conversation. For the MSP line it is also the proof page: a client who can see their own server's graphs argues less about upkeep fees.

## What the official docs say

From the repo README, Beszel is "a lightweight server monitoring platform that includes Docker statistics, historical data, and alert functions", with a hub built on PocketBase and agents on monitored systems, official Docker images for both, and quick-start documentation at beszel.dev. Listed features: historical CPU/memory/disk/network data, per-container stats, configurable alerts, network monitoring, S.M.A.R.T. disk health, multi-user with OAuth/OIDC, and automatic backups.

What the README does not spell out, and what matters for a paid install: the agent needs to reach the hub (or the hub reach the agent), so client machines behind NAT need a deliberate network answer — Tailscale, already in the stack, is the obvious one, and the first install should prove that pairing. Alert quality is the other unknown: a monitor that cries wolf gets muted, so thresholds and notification channels have to be tuned on a real machine before this is sold as "we will know before you do".

## What to check on a real install (before this becomes a paid service)

1. Hub install (Docker) plus agent on a second machine: how long from start to first graphs, and how much RAM do hub and agent use idle?
2. Agent reachability: connect a machine behind NAT through Tailscale — does it stay connected across reboots and IP changes?
3. Container stats: run the office stack's containers and confirm per-container CPU/memory/network match reality.
4. Alerts: fill a disk past threshold and kill a container — do alerts arrive, how fast, and through which notification channel?
5. History: after 48 hours, how much disk does history use, and are graphs still readable at that range?
6. S.M.A.R.T.: does disk health show for the test box's drive, and what does it say on a virtual disk?
7. Backup and restore: back the hub up to disk/S3, restore it on a fresh machine, confirm users, systems and history survive.
8. Compare honestly with the current standard: Beszel vs Portainer + Prometheus vs Netdata on RAM, setup time and what the client actually looks at — then pick one default.

## If this becomes a paid setup

- Buyer: every existing install first — this is a delivery-standard piece, not a standalone sale — and MSP/agency clients who want one page across all their client machines.
- Sell: bundled into installs and the monthly upkeep ("your server, watched, with alerts before downtime"), or as the monitoring layer in subcontractor jobs. Price not set until the first real hub has run. The pitch is one line: one page, every machine, warned before the disk fills or the box dies.
