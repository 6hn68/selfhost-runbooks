# Caddy — the automatic-HTTPS reverse proxy that replaces the Nginx + certbot dance

Caddy is an extensible web server that uses TLS by default: write a few lines of Caddyfile and it serves the site, fetches and renews certificates automatically (Let's Encrypt and ZeroSSL as issuers, with multi-issuer fallback), and reverse-proxies to the app behind it. It speaks HTTP/1.1, HTTP/2 and HTTP/3, takes its whole configuration from one document (Caddyfile or JSON), can be reconfigured on the fly through a JSON API, and extends through plugins built with `xcaddy`. One static binary, no external dependencies — not even libc.

- Source: https://github.com/caddyserver/caddy, 80,174 stars, Apache-2.0, checked 2026-12-10
- License note: Apache-2.0. Selling installs is fine: we install the unmodified binary on the client's own machine. The README states "Caddy" is a registered trademark of Stack Holdings GmbH — do not present the work as official Caddy, and call it "Caddy" or "the Caddy web server", not "Caddy Server".

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-10

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real reverse-proxy setup has run.

## Why this one matters now

The delivery standard today is Nginx Proxy Manager: a web UI, a database, and a container to keep alive, just to terminate TLS and forward traffic. Caddy does the same job in a few lines of text, with certificates handled automatically and no UI to maintain. For the common client case — one domain, one or two apps behind it — Caddy is less moving parts, fewer things to break, and a config file the client can actually read. It is not a replacement for NPM everywhere (NPM's web UI is friendlier for a client who wants to add their own domains), so the honest move is to run both on real installs and pick a default per client shape: Caddy where the setup is fixed and should never be touched, NPM where the client will add domains themselves.

## What the official docs say

From the repo README: install is a download from GitHub Releases placed in PATH; build from source with `go build` in `cmd/caddy`, or `xcaddy build` for version info and plugins. A Caddyfile is the easy configuration, native JSON is the full configuration, and the JSON API allows dynamic changes. Automatic HTTPS covers public names via Let's Encrypt and ZeroSSL, a fully-managed local CA for internal names and IPs, and multi-issuer fallback; the README claims it "stays up when other servers go down due to TLS/OCSP/certificate-related issues". Two things the README does not spell out that matter for a paid install:

- Automatic issuance needs public ports 80/443 reachable. If the client's server sits behind CGNAT or a firewall that blocks 80/443, certificates will not issue — check port reachability before quoting, and have the local-CA fallback ready for internal-only names.
- Binding low ports on Linux needs privileges (`sudo setcap cap_net_bind_service=+ep ./caddy` per the README) — part of the install checklist, not an afterthought.

## What to check on a real install (before this becomes a paid service)

1. One Caddyfile, one domain, one app behind it: how many lines, and how long from first run to a valid public certificate?
2. Renewal: does the certificate actually renew without intervention, and where does Caddy store it (backup story)?
3. Reverse proxy to a Docker app on the same box: does the config stay readable, and does Caddy restart cleanly after a reboot?
4. Internal-only name via the local CA: does the browser trust it, and what does the client have to install?
5. JSON API: can the config be changed without a restart, and is the admin endpoint locked down (never exposed to the internet)?
6. Side-by-side with Nginx Proxy Manager on the same class of install: line count of the config, time to first HTTPS, and which one the client can actually maintain.
7. Log and metrics output: what does the client see when a site is down, and does it feed into the Prometheus piece of the delivery standard?

## If this becomes a paid setup

- Buyer: anyone buying a website, a web app, or any install that needs HTTPS — personal site owners, small companies, indie shops.
- Sell: as the HTTPS and reverse-proxy piece of any install ("your site is on HTTPS, certificates renew themselves, nothing to maintain"), priced per site once the first real setup has run. Price not set until then. The pitch is one line: your site gets HTTPS and stays on HTTPS, and the configuration is three lines you can read.
