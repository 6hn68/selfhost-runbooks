# Authelia — one login and two-step check in front of every self-hosted app

Authelia is an open-source authentication and authorization server: a single sign-on portal with multi-factor authentication that sits in front of the apps you already self-host. It speaks OpenID Connect 1.0 and OAuth 2.0 (OpenID Certified), supports WebAuthn security keys, TOTP, Duo push and passkeys, and enforces fine-grained access rules by subdomain, user, group, URI, method and network — one-factor for the wiki, two-factor for the admin panel. It pairs with the reverse proxies already in our stack: nginx, Traefik, Caddy, Envoy and HAProxy. There is no official cloud; the project runs on sponsors, so self-hosting is the product.

- Source: https://github.com/authelia/authelia, 29,916 stars, Apache-2.0, checked 2026-12-12
- License note: Apache-2.0. Selling installs is fine. Keep licence and NOTICE files with any redistributed copy, and never present the work as official Authelia support.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-12

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real install has protected real apps without locking anyone out.

## Why this one matters now

The office stack already has authentik in the candidate list for one-login SSO, but authentik is a full identity platform — heavy to run and heavier to explain to a five-person office. Authelia is the lighter shape of the same promise: a login portal plus two-step checks in front of Gitea, ONLYOFFICE, Bitwarden and the rest, configured in files, running in one small container. Which one becomes the standard is an empirical question — setup time, RAM, and what breaks when a user loses their phone. Security is also the easiest upsell there is: every client who puts an app on the internet eventually asks "how do I stop strangers guessing passwords", and this is the answer that does not rent them another SaaS seat.

## What the official docs say

From the repo README, Authelia is "an open-source authentication and authorization server and portal fulfilling the identity and access management (IAM) role of information security in providing multi-factor authentication and single sign-on (SSO) for your applications via a web portal", with Docker, Kubernetes (Helm chart in beta), static binaries and distro packages as install routes, and Docker Compose example bundles (Local/Lite) to start from. Access control rules decide per resource whether one factor, two factors, or a denial applies.

What the README does not spell out, and what matters for a paid install: Authelia protects apps at the reverse proxy, so every app's proxy config has to be touched and tested — an app that bypasses the proxy bypasses the login. Recovery is the other half: a user who loses their TOTP secret or security key needs a documented way back in that is not "call us and we turn security off". The first real install has to write that procedure down and test it, because that phone call is guaranteed.

## What to check on a real install (before this becomes a paid service)

1. Docker Compose install in front of one real app (Gitea) behind Caddy: how long from start to first protected login, and how much RAM idle?
2. Two-factor enrolment: register TOTP and a passkey for a test user — how many steps, and where do non-technical users get stuck?
3. Access rules: one-factor for a read-only app, two-factor for an admin path, deny for everyone else — do the rules behave exactly as written?
4. OIDC: connect one app that supports OpenID Connect and confirm single sign-on actually signs in once for both.
5. Lockout and recovery: lose the TOTP secret on purpose, follow the written recovery procedure, time it.
6. Bypass check: confirm the protected app cannot be reached directly, skipping the proxy and the login.
7. Compare honestly with authentik on setup time, RAM and admin effort for a five-person office — then pick one SSO standard, not both.

## If this becomes a paid setup

- Buyer: office-stack buyers putting apps on the internet, and any client who has already had a password-guessing scare; MSP clients who need the same login policy across installs.
- Sell: as the "one login, two-step check, every app" security add-on to the office stack — install plus wiring each app's proxy plus enrolling the client's users and writing the recovery procedure as the handover proof — priced per install once the first real setup has run. Price not set until then. The pitch is one line: strangers meet a locked door with two locks, your team signs in once.
