# GoatCounter — privacy-friendly stats for a site you already run

GoatCounter is web analytics without personal tracking: no cookies, no unique visitor IDs, no GDPR banner needed. One script tag on a page, or a tracking pixel with no JavaScript at all. A sane replacement for Google Analytics on small sites.

- Source: https://github.com/arp242/goatcounter (6,217 stars, checked 2026-12-05)
- License: EUPL 1.2 (slightly modified; LICENSE file in the repo). Copyleft: if you distribute a modified version, share the source. The `count.js` snippet itself is ISC.
- Needs almost nothing: one static binary, SQLite by default, Postgres optional.

## Status: TESTED on my box, 2026-12-07

Ran v2.7.0 on the test box (4 CPU limited to 1.5, 8 GB RAM, Ubuntu 24.04, no Docker). Binary is 13.9 MB, one file. `db create site` took 0.34 s. Server up in about 3 s, homepage answered 200, the `/count` tracking pixel answered 200, idle RAM about 61 MB. Two gotchas the README does not spell out: create the database with `-createdb` and the `sqlite3+file` connection string form, or the create command fails saying the database does not exist; and the homepage redirects (303) to login when the request host is not the site vhost, which is normal, not a failure.

## Commands (from the README)

Docker:

```bash
docker run -p 8080:8080 -v goatcounter-data:/home/goatcounter/goatcounter-data arp242/goatcounter
```

Or the binary:

```bash
goatcounter serve
```

Create the first site (wizard at http://localhost:8080, or CLI). The database file must be created first, use `-createdb` and the `sqlite3+file` form, or the command fails:

```bash
goatcounter db create site -vhost=stats.example.com -user.email=me@example.com -db 'sqlite3+goatcounter.sqlite3' -createdb
goatcounter serve -listen=127.0.0.1:8080 -db 'sqlite3+goatcounter.sqlite3'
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
- Sell: as a cheap add-on to an existing install, not a standalone product. Tested 2026-12-07: v2.7.0, 13.9 MB binary, 0.34 s to create the site, about 61 MB RAM idle, pixel answers 200. No price set yet — it takes minutes to add, so it should be priced like an add-on, not a project.
- The honest pitch is the privacy line: no personal data collected, no banner needed, data exportable. Do not promise GDPR compliance as a legal opinion.
