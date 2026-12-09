# OpenSign — free, self-hosted e-signing (the DocuSign alternative) for the office stack

OpenSign is a free, open-source electronic signature platform: sign PDFs online, invite multiple signers in sequence, use templates, verify guest signers by email OTP, and keep audit trails with a completion certificate for every signed document. It also has an API and Zapier integration, so signing can plug into other tools.

- Source: https://github.com/OpenSignLabs/OpenSign, 7,403 stars, checked 2026-12-09
- License note: the README says OpenSign is "licensed under the AGPL-3 License", but GitHub's license field shows Other (NOASSERTION). Read the LICENSE file in the repo before any commercial use — do not rely on the badge alone. AGPL-3.0 means: selling installs is fine; if you change OpenSign's own code and run it for others, you must share the changed source. And never promise legal validity: under the E-Signature Law only a "reliable electronic signature" equals handwriting. The platform is technology, not a legal opinion — say so in the contract.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-09

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real install has run.

## Why this one matters now

The B stack (Gitea + ONLYOFFICE + Bitwarden + Netdata) is an office suite with no signing step — and trade clients sign contracts, quotes and NDAs every day. Today that means paying DocuSign, or printing and scanning. OpenSign closes that loop on the same server, reusing the same ops: one box, one backup, one login story. It is the B stack's missing module, not a fourth standalone product — "office stack + e-sign" as one package, which is exactly the shape a small trade company buys.

## What the official docs say

From the repo README, the simplest install is the official Docker images, one command on Linux/macOS:

```bash
export HOST_URL=https://opensign.yourdomain.com && curl --remote-name-all https://raw.githubusercontent.com/OpenSignLabs/OpenSign/main/docker-compose.yml https://raw.githubusercontent.com/OpenSignLabs/OpenSign/main/Caddyfile https://raw.githubusercontent.com/OpenSignLabs/OpenSign/main/.env.local_dev && mv .env.local_dev .env.prod && docker compose up --force-recreate
```

Two things the README does spell out that matter for a paid install:

- The default MongoDB instance used in deployment is not persistent and will be cleared on every restart. To retain data, configure and supply your own MongoDB connection URL. A client install that loses every signed document on reboot is worse than no install — the persistence step is part of the job, not an extra.
- Features that matter for trade clients are all in the README: multi-signer support with enforced signing sequence, PDF templates, expiring documents and rejection with a reason, guest-signer email OTP verification, audit trails with timestamps/IP/email/phone, and a completion certificate generated when a document is completed.

## What to check on a real install (before this becomes a paid service)

1. Run the official Docker command on the test box: does it start, and how long to the first login?
2. Configure a real MongoDB connection, then restart the stack: are users, documents and signatures still there?
3. Walk one full signing flow end to end: send an invite, sign as the guest, check the signature lands on the PDF and the completion certificate has timestamps and IP.
4. SMTP: does the signing invitation email actually arrive (client's own SMTP, not a test account)?
5. Make one contract template (a trade quote/NDA) and reuse it for a second document: does the template flow work?
6. Guest OTP: does the email-code check actually gate the signing page?
7. Backup and restore: back up, wipe, restore — do the signed documents and audit trails come back?

## If this becomes a paid setup

- Buyer: the same small trade companies as the B stack, plus small law firms and freelancers who sign things every week and are tired of paying per-envelope.
- Sell: as the signing module of the B stack ("office stack + e-sign", deployed on the same server), or as a standalone install. Price not set until the first real install has run. The pitch is one line: your contracts get signed online, on your own server, with a paper trail — no per-envelope bill, and the signed PDFs never leave your machine.
