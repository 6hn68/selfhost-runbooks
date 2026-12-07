# Dokploy — one dashboard to deploy and watch every client install (PaaS)

Dokploy is a free, self-hostable Platform as a Service: the open-source answer to Vercel, Netlify and Heroku. One install on a VPS, then every app, database and site is deployed and managed from one web panel instead of by hand over SSH. For the MSP line this is the missing control layer: instead of installing the three setups one by one on each client's machine, the MSP gets a panel where each client install is one click, with backups, HTTPS and monitoring in the same place.

- Source: https://github.com/Dokploy/dokploy (38,928 stars, checked 2026-12-07)
- License note: GitHub metadata shows NOASSERTION. The repo's LICENSE.MD says content outside any `/proprietary` directory is Apache-2.0; proprietary parts are under LICENSE_PROPRIETARY. Enterprise features (SSO/OIDC/SAML, SCIM, audit logs, whitelabeling, custom roles) need the paid Enterprise plan. Selling installs of the open-source core is fine; don't sell SSO or whitelabeling unless the buyer pays for Enterprise.

## Status: handbook written from official docs, NOT yet tested on my box

My test box has no Docker, and Dokploy installs as Docker containers. I have not run the steps below end to end. Do not sell this as tested until someone runs it on a real install and fills in the timings.

## What the official docs say

From the repo README, one command on a VPS:

```bash
curl -sSL https://dokploy.com/install.sh | bash
```

Then open the panel and add apps. What the panel covers, per the README:

- **Applications**: deploy Node.js, PHP, Python, Go, Ruby and more via Nixpacks, buildpacks, a Dockerfile, or a static site. Deploy from GitHub/GitLab/Bitbucket/Gitea, a Docker image, or drag-and-drop, with auto-deploy on push and one-click rollback.
- **Docker Compose**: native support for Compose and Swarm stacks — the three setups in this repo can each go in as one Compose file.
- **Databases**: one-click PostgreSQL, MySQL, MariaDB, MongoDB, Redis, libSQL, with scheduled backups to S3-compatible storage.
- **Templates**: 700+ one-click templates (Plausible, PocketBase, Cal.com and more).
- **Domains & HTTPS**: Traefik routing with automatic Let's Encrypt certificates, redirects, basic auth, middlewares.
- **Monitoring**: real-time CPU, memory, storage and network per resource, plus logs shipped to Grafana/Prometheus or others.
- **Multi-server**: deploy to remote servers and move services between them; AI agents can drive it through the official MCP server.

## What to check on a real install (before this becomes a paid service)

1. Does `install.sh` finish on a 2 vCPU / 4 GB VPS, and how long? What does it need (ports 80/443 open, a domain or just an IP)?
2. Deploy the three setups as Compose stacks inside Dokploy end to end: does the Gitea stack's compose file deploy unchanged, or does Dokploy need its own format?
3. Backup and restore: back up one app from the panel, delete it, restore it — does the data come back?
4. HTTPS with a real domain: does Let's Encrypt issue automatically, and does it renew?
5. Free-core limit: does anything the MSP needs (SSO for the client's staff, audit log, whitelabel) sit behind the Enterprise paywall? If yes, say so in the quote, don't promise it.

## If this becomes a paid setup

- Buyer: an MSP or small dev team that already pays for installs one by one and wants one panel to run them all — the same buyer as the subcontractor line, one step up.
- Sell: one-time install of Dokploy on the buyer's VPS, the three setups deployed through it, one backup tested, staff shown the panel. Price not set yet — set it after the first real install. Position it as the management layer on top of the $149/$199/$449 setups, not a replacement for them.
