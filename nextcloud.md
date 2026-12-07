# Nextcloud — your own file cloud: files, calendar, contacts, video calls

Nextcloud is a private file cloud: files, contacts and calendars synced across every device, share links for outsiders, and hundreds of apps — Calendar, Contacts, Mail, Talk video calls — on the buyer's own server instead of Google Drive or Dropbox. It is the piece the office stack is missing: Gitea holds the code, Nextcloud holds everything else.

- Source: https://github.com/nextcloud/server (37,743 stars, AGPL-3.0, checked 2026-12-07)
- Official install method: https://github.com/nextcloud/all-in-one (10,938 stars, AGPL-3.0, checked 2026-12-07)
- License note: AGPL-3.0. Selling installs is fine; if you change Nextcloud's own code and run it for others, you must share the changed source. Don't brand the service "Nextcloud" — sell it as "your own file cloud".

## Status: handbook written from official docs, NOT yet tested on my box

My test box has no Docker, and the official install (All-in-One) is Docker-based. I have not run the steps below end to end. Do not sell this as tested until someone runs it on a real install and fills in the timings.

## What the official docs say

The official install method is Nextcloud All-in-One (AIO): one master container that sets up Nextcloud + PostgreSQL + Redis + caching, with Nextcloud Office, Talk, backup and antivirus as optional add-ons. From the AIO readme, on Linux with Docker installed (not the snap package):

```bash
sudo docker run \
  --init \
  --sig-proxy=false \
  --name nextcloud-aio-mastercontainer \
  --restart always \
  --publish 80:80 \
  --publish 8080:8080 \
  --publish 8443:8443 \
  --volume nextcloud_aio_mastercontainer:/mnt/docker-aio-config \
  --volume /var/run/docker.sock:/var/run/docker.sock:ro \
  ghcr.io/nextcloud-releases/all-in-one:latest
```

Then open `https://<server-IP>:8080` (self-signed certificate, accept it), enter a domain, and pick the optional containers in the web UI. AIO handles Let's Encrypt certificates automatically, daily Borg backups with one-click restore, and updates from the same UI. No domain yet? AIO can register a free `*.dedyn.io` domain via deSEC from the UI. If Talk video calls are enabled, open port 3478 TCP+UDP. For production the AIO readme suggests its example compose file instead of `docker run`.

## What to check on a real install (before this becomes a paid service)

1. Does the master container finish on a 2 vCPU / 4 GB VPS, and how long until the first login?
2. Nextcloud Office: open a real .docx, edit it in the browser, save — does it round-trip without breaking formatting?
3. Talk: a video call between two browsers on the installed instance — does it connect without a separate TURN server?
4. Backup and restore from the AIO UI: back up, wipe, restore — do the files and users come back?
5. A 1 GB file upload over the web UI, and the phone app syncing one folder — how long, and does it resume after a dropped connection?
6. Does it live happily next to the Gitea stack on the same box, or does it want its own VPS (ports, memory)?

## If this becomes a paid setup

- Buyer: the same small office that buys the Gitea stack — they already pay for Google Workspace or Dropbox and want the files on their own server. Also any buyer who asks "where do our files live?"
- Sell: one-time install on the buyer's own VPS, Nextcloud Office turned on, their files migrated in, backup tested once, staff shown the phone app. Price not set yet — set it after the first real install. Position it as the file-cloud add-on to the office stack, priced like the other setups, not as a fourth standalone product.
