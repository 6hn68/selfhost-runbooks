# Paid setup

If you want one of these running on your own machine without doing it yourself, I do the install over a screen share. You keep every password; I don't keep copies of your files.

- Local AI (llama.cpp + chat page + OpenAI-compatible API): from $149
- Small-office stack (Gitea, ONLYOFFICE, Bitwarden Lite, Netdata, backups, HTTPS): $199 for Gitea + backups, $399 for all four
- Encrypted notes (Standard Notes sync) and Monica contacts: $149 for one, $249 for both with import

Optional monthly upkeep from $39.

## For agencies and MSPs

If your client needs their data to stay on their own machine, I can do the install as your subcontractor. You keep the client relationship and the billing; I do the setup over a screen share, the client types every password. Same three setups, same prices, quoted per job. Email 6hn68@proton.me with the hardware and what needs running.

## New candidates — handbooks written, not yet tested or priced

- [Ente](ente.md): encrypted photo backup on the buyer's own server. Handbook done 2026-12-05. Needs a real install first (Docker; official self-host support is limited).
- [Marker](marker.md): turn a pile of PDFs into Markdown, priced per batch. Handbook done 2026-12-05. Needs a real batch first to measure per-page time.
- [GoatCounter](goatcounter.md): privacy-friendly site stats as a cheap add-on to an existing install. Handbook done 2026-12-05.
- [RAGFlow](ragflow.md): company knowledge base — staff ask questions, answers cite the company's own documents. Handbook done 2026-12-06. Needs a real install first (4 CPU / 16 GB RAM, Docker; official v1.0.0, Apache-2.0).
- [mailcow](mailcow.md): full company mail server on the buyer's own VPS — the missing piece of the office stack. Handbook done 2026-12-06. Needs a real install first (domain + DNS + port 25 open; GPL-3.0).
- [authentik](authentik.md): one login (SSO) for the office-stack apps. Handbook done 2026-12-06. Needs a real install first (Docker; code MIT, enterprise features separate EE license).
- [Dokploy](dokploy.md): one dashboard to deploy and manage every client install — the control layer for the MSP line. Handbook done 2026-12-07. Needs a real install first (VPS + Docker; core Apache-2.0, enterprise features separate license).
- [Gatus](gatus.md): live status page + alerts bundled into every install, so the client sees green before they feel downtime. Handbook done 2026-12-07. Needs a real install first (Docker; Apache-2.0).
- [Nextcloud](nextcloud.md): your own file cloud — the office stack's missing piece. Handbook done 2026-12-07. Needs a real install first (Docker + domain, official All-in-One; AGPL-3.0).
- [Glance](glance.md): team homepage — feeds, server stats and Docker status on one page. Handbook done 2026-12-08. Needs a real install first (Docker; AGPL-3.0).
- [LocalAI](localai.md): the whole local AI stack in one install — chat, voice, images, document Q&A, team quotas. Upgrade path for the $149 local-AI service (replaces llama.cpp + chat page as the default). Handbook done 2026-12-08. Needs a real install first (Docker; MIT).
- [LiteLLM](litellm.md): one gateway for every model a team pays for — virtual keys, per-person spend tracking, automatic fallbacks. Add-on to the local-AI service, and the reason to keep paying yearly upkeep. Handbook done 2026-12-08. Needs a real install first (pip install; core MIT, enterprise features separate license).
- [Delivery standard](delivery-standard.md): Portainer + Prometheus ship with every install from now on — the client can manage their own containers, and problems alert before the client feels them. Handbook done 2026-12-08. Needs a real install first (Portainer Zlib, Prometheus Apache-2.0).
- [LibreChat](librechat.md): one chat page for every model — Agents, MCP tools, multi-user with an admin panel. Front-end upgrade for the $149 local-AI service. Handbook done 2026-12-09. Needs a real install first (Docker Compose; MIT).
- [vLLM](vllm.md): high-throughput LLM serving — OpenAI-compatible API, many users at once on one GPU. Performance tier for the local-AI service. Handbook done 2026-12-09. Needs a real install first, on a GPU machine (pip install; Apache-2.0; model weights licensed separately).
- [OpenSign](opensign.md): free e-signing — contracts, templates, audit trail with completion certificate. Signing module for the office stack. Handbook done 2026-12-09. Needs a real install first (Docker; README says AGPL-3.0, GitHub license field shows NOASSERTION — read the LICENSE file before selling).
- [Tailscale](tailscale.md): private mesh network — every device on one secure LAN, no public ports. Security layer for all three services. Handbook done 2026-12-10. Needs a real two-machine setup first (one install command per machine; BSD-3-Clause; Personal plan is non-commercial — business clients need Standard seats or self-hosted Headscale).
- [Caddy](caddy.md): automatic-HTTPS web server and reverse proxy — a few lines of Caddyfile and certificates renew themselves. Delivery-standard alternative to Nginx Proxy Manager. Handbook done 2026-12-10. Needs a real install first (single binary; Apache-2.0; "Caddy" is a registered trademark — never present work as official).
- [Typebot](typebot.md): lead-capture chatbot for the client's website — drag-and-drop builder, embeds as a bubble, collects bookings and contact details. Lead-capture layer for the local-AI service. Handbook done 2026-12-10. Needs a real install first (Docker Compose; Functional Source License — read the LICENSE file before selling; never sell multi-tenant "Typebot hosting").
- [Quivr](quivr.md): content search + alerts — point it at sources, write alert rules, get pinged when something new matches. Monitoring layer for watchlists (suppliers, competitors, regulators) and for our own inquiry watch and info-gap sweep. Handbook done 2026-12-11. Needs a real install first (Docker Compose; MIT; repo moved under The-Vibe-Company org — confirm clone URL on the day).
- [Khoj](khoj.md): personal AI that answers from your own notes and documents — chat with any local or online model, Obsidian/WhatsApp/phone clients, custom agents and scheduled research. Question layer on top of the local-AI service and the notes service. Handbook done 2026-12-11. Needs a real install first (Docker image or pip; AGPL-3.0 — one install per client, never sell shared "Khoj hosting").
- [Postiz](postiz.md): one dashboard to schedule posts to Instagram, YouTube, LinkedIn, Reddit, TikTok, Facebook, Pinterest, X and more, with analytics and AI drafting. "Post everywhere, once a week" setup for shops and exporters; our own social posts are the dogfood case first. Handbook done 2026-12-11. Needs a real install first (Docker; AGPL-3.0 — one install per client, never sell shared "Postiz hosting"; each platform needs its own developer-app approval).
- [Langfuse](langfuse.md): every AI call traced, evaluated and costed — prompt versions, LLM-as-a-judge evals, per-user spend. "Prove your AI works" add-on to the local-AI service. Handbook done 2026-12-12. Needs a real install first (Docker Compose; MIT core — the `ee/` folders are under the Langfuse Enterprise License, never enable or resell EE features without the client's own licence).
- [Beszel](beszel.md): one light page watching every server — history, container stats, S.M.A.R.T. disk health, alerts. Delivery-standard monitoring piece for every install and the MSP line. Handbook done 2026-12-12. Needs a real install first (Docker hub + agent per machine; MIT).
- [Authelia](authelia.md): one login and two-step check (TOTP, passkeys, WebAuthn) in front of every self-hosted app, rules per subdomain/user/group. Lighter SSO alternative to authentik for the office stack. Handbook done 2026-12-12. Needs a real install first (Docker; Apache-2.0).

No price and no buy link until each one has a real install behind it.

Buy links: local AI https://6hn68.gumroad.com/l/vheofb · Gitea stack https://6hn68.gumroad.com/l/ooydy · notes/contacts https://6hn68.gumroad.com/l/zebwbu · all three ($449) https://6hn68.gumroad.com/l/jupych

Contact: 6hn68@proton.me. Tell me what hardware you have and what you want running.
