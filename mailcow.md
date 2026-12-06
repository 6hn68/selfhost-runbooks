# mailcow — your own company email server, with webmail, calendar, and spam filtering

mailcow is a complete mail server in one Docker Compose file: Postfix (send/receive), Dovecot (mailboxes), Rspamd (spam), ClamAV (virus scan), SOGo (webmail + calendar + contacts), and one admin panel for domains and mailboxes. It replaces paying per-mailbox for Google Workspace or Microsoft 365 — the buyer owns the domain and the mail store.

- Source: https://github.com/mailcow/mailcow-dockerized (13,912 stars, GPL-3.0, checked 2026-12-06)
- Official paid support contracts exist (Servercow). This page is the self-host route.
- License note: GPL-3.0. Selling installs is fine; if you change mailcow's own code and run it for others, you must share the changed source. The mailcow name is a registered trademark — don't brand the service "mailcow", sell it as "your own mail server".

## Status: handbook written from official docs, NOT yet tested on my box

My test box has no Docker, and mailcow documents a minimum of 6 GiB RAM + 1 GiB swap. I have not run the steps below end to end. Do not sell this as tested until someone runs it on a real install and fills in the timings.

## What the official docs say

From docs.mailcow.email (Install page):

```bash
apt update && apt install -y git openssl curl gawk coreutils grep jq
su
umask 0022
cd /opt
git clone https://github.com/mailcow/mailcow-dockerized
cd mailcow-dockerized
./generate_config.sh   # asks for your FQDN, e.g. mail.yourdomain.com
docker compose pull
docker compose up -d
```

Then open `https://MAILCOW_HOSTNAME/admin` (default login `admin` / `moohoo` — change immediately), add your domain and mailboxes, and publish the DKIM record mailcow generates.

Three things the docs insist on before you start:

- You need a real domain with DNS under your control: an A record for the mail hostname and an MX record pointing at it, plus SPF/DKIM/DMARC. Without those, other servers reject your mail.
- Port 25 must be open inbound and outbound. Many cheap VPS providers block port 25 by default — check this before promising anything.
- Do not install on a NAS, OpenVZ, Virtuozzo, or LXC. Full virtualization (KVM, ESXi, Hyper-V) or bare metal only.

## What to check on a real install (before this becomes a paid service)

1. Does `docker compose up -d` finish on a 2 vCPU / 6 GB box, and how long?
2. Send a test mail to Gmail and Outlook — does it land in the inbox or spam? (This is the whole ballgame for a mail server.)
3. PTR (reverse DNS) record: can the buyer get one from their VPS provider, and does it match the mail hostname?
4. Migration story: moving existing mailboxes from Gmail/365 into mailcow — what tool, how long per mailbox?
5. Backup story: mailcow ships a backup script — run it once, restore once, prove it works.

## If this becomes a paid setup

- Buyer: small companies paying per-mailbox for Workspace/365, or any business that wants its email on its own server — the same buyer as the Gitea office stack, which is exactly why it fits: the office stack already sells "email first" for the full $399 set.
- Sell: one-time install on the buyer's own VPS, domain + DNS records set up, first mailboxes created, one inbox-to-Gmail deliverability test passed. Price not set yet — set it after the first real install, anchored on what the buyer currently pays per year for hosted mail, not before.
