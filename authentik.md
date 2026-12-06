# authentik — one login for all the office apps (SSO)

authentik is an open-source identity provider: one username and password (plus 2FA) that signs staff into Gitea, ONLYOFFICE, Bitwarden, and anything else that speaks SAML, OAuth2/OIDC, or LDAP. It is the glue that turns a pile of separate logins into "one login for the office" — and it is how you stop staff reusing one password everywhere.

- Source: https://github.com/goauthentik/authentik (26,575 stars, code MIT per README badge, checked 2026-12-06)
- Official enterprise offering exists (authentik EE, separate license). This page is the open-source route.
- License note: GitHub metadata shows NOASSERTION; the README license section badges the code MIT, the docs CC BY-SA 4.0, and enterprise features under the authentik EE license. Selling installs of the open-source edition is fine; enterprise features need their license.

## Status: handbook written from official docs, NOT yet tested on my box

My test box has no Docker, and authentik's recommended install is Docker Compose. I have not run the steps below end to end. Do not sell this as tested until someone runs it on a real install and fills in the timings.

## What the official docs say

From the repo README and docs.goauthentik.io, Docker Compose is the recommended install for small setups (Kubernetes/Helm for larger ones):

```bash
# download the official compose file and env template from docs.goauthentik.io
wget https://goauthentik.io/docker-compose.yml
# fill in .env: AUTHENTIK_SECRET_KEY and the Postgres password
docker compose up -d
```

Then open `https://your-server:9000` and finish the initial setup in the web UI (first account becomes admin). After that, add each app as a provider: Gitea and most office tools take OIDC, older tools take SAML or LDAP.

## What to check on a real install (before this becomes a paid service)

1. Does `docker compose up -d` finish on a 2 vCPU / 4 GB box, and how long?
2. Gitea login through authentik OIDC end to end: does a staff member click once and land inside Gitea with the right username?
3. 2FA story: TOTP per user, and what happens when someone loses their phone — who resets it?
4. Password reset and lockout: if the admin locks themselves out, what is the recovery path?
5. Does it sit behind the same Nginx Proxy Manager / HTTPS setup as the rest of the office stack, or does it need its own port?

## If this becomes a paid setup

- Buyer: any small team running two or more of the office-stack apps — the Gitea office stack buyer, once they have Gitea + ONLYOFFICE + Bitwarden and are tired of three logins.
- Sell: one-time install on the buyer's own server, wired into their existing apps, 2FA turned on for everyone, one recovery drill done. Price not set yet — set it after the first real install, sold as an add-on to the office stack, not a standalone product.
