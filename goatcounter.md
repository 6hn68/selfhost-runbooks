# GoatCounter — privacy-friendly stats for a site you already run

GoatCounter is web analytics without personal tracking: no cookies, no unique visitor IDs, no GDPR banner needed. One script tag on a page, or a tracking pixel with no JavaScript at all. A sane replacement for Google Analytics on small sites.

- Source: https://github.com/arp242/goatcounter (6,217 stars, checked 2026-12-05)
- License: EUPL 1.2 (slightly modified; LICENSE file in the repo). Copyleft: if you distribute a modified version, share the source. The `count.js` snippet itself is ISC.
- Needs almost nothing: one static binary, SQLite by default, Postgres optional.

## Status: handbook written from official docs, NOT yet tested on my box

I have not run GoatCounter on this machine. The commands below are copied from the repo README, not from a run.

## Commands (from the README)

Docker:

```bash
docker run -p 8080:8080 -v goatcounter-data:/home/goatcounter/goatcounter-data arp242/goatcounter
```

Or the binary:

```bash
goatcounter serve
```

Create the first site (wizard at http://localhost:8080, or CLI):

```bash
goatcounter db create site -vhost=stats.example.com -user.email=me@example.com
```

Put this on every page you want counted:

```html
<script data-goatcounter="https://yoursite.goatcounter.com/count"
        async src="//gc.zgo.at/count.js"></script>
```

For self-hosted, point `data-goatcounter` at your own domain. The dashboard shows browsers, locations, screen sizes, referrers and campaigns. All data exports as CSV/JSON; the owner can leave any time.

## What to check on a real install (before selling it)

1. Does the binary run on the same box as the client's site, and how much RAM does it actually use?
2. HTTPS in front: Caddy/NGINX reverse proxy, or GoatCounter's own ACME (`goatcounter serve -listen=:443 -tls=tls,rdr,acme`).
3. Backups: the SQLite file is the whole database — copy it nightly and test a restore once.

## If this becomes a paid add-on

- Buyer: anyone who just had a self-hosted tool installed and wants to know if anybody visits — or any small business that hates the Google Analytics cookie banner.
- Sell: as a cheap add-on to an existing install, not a standalone product. No price set yet — it takes minutes to add, so it should be priced like an add-on, not a project.
- The honest pitch is the privacy line: no personal data collected, no banner needed, data exportable. Do not promise GDPR compliance as a legal opinion.
