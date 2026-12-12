# selfhost-runbooks

**Want someone to set this up on your machine?** I do it over a screen share. You type every password yourself; I keep none.

| Setup | Price | Buy |
|---|---|---|
| Local AI: llama.cpp + chat page + OpenAI-style API | $149 | [Gumroad](https://6hn68.gumroad.com/l/vheofb) |
| Gitea + nightly backup + HTTPS (full office set with ONLYOFFICE, Bitwarden Lite, Netdata: $399, email first) | $199 | [Gumroad](https://6hn68.gumroad.com/l/ooydy) |
| Standard Notes sync or Monica contacts | $149 | [Gumroad](https://6hn68.gumroad.com/l/zebwbu) |
| All three | $449 | [Gumroad](https://6hn68.gumroad.com/l/jupych) |

不确定自己的机器能不能装？先花 $9 做个适配检查：[Fit check — will self-hosted AI run on your machine?](https://6hn68.gumroad.com/l/loqwpc)——全额抵安装费，装不起来全额退。装完会看到什么，先看 [装完长什么样](installed-looks-like.md)。

If a paid API or the vendor's own hosted plan is cheaper for you, I'll say so and refund. Not sure it fits? Read [FIT.md](FIT.md) first. Questions first: 6hn68@proton.me

Agencies: I also install as a subcontractor for your clients — same setups, quoted per job. Details in [services.md](services.md).

Short, tested notes for putting common open-source tools on your own machine. Every page says what I ran, on what hardware, how long it took, and what broke on the way.

Test box for these notes: 4 vCPU (capped at 1.5 CPU), 8 GB RAM, Ubuntu 24.04, no GPU, no Docker.

| Tool | What it gives you | Time on the test box | Notes |
|---|---|---|---|
| [llama.cpp](llama-cpp.md) | ChatGPT-style chat + OpenAI-compatible API, fully local | 53 s from download to first answer | 0.5B model, ~6 tokens/s on CPU |
| [Gitea](gitea.md) | Private GitHub-style code hosting | 2 min 38 s | refuses to run as root; git config path gotcha |
| [Monica](monica.md) | Personal CRM: contacts, notes, reminders | about 25 min (mostly downloads) | Composer 10 s connect timeout on slow links; set MONICA_SELF_HOSTED=true |
| [Standard Notes](standard-notes.md) | Encrypted notes sync server | about 15 min | npm package has unpublished deps; fixed with overrides + local Redis |
| [Ente](ente.md) | Encrypted photo backup on your own server | not tested yet | handbook from official docs; test box has no Docker |
| [Marker](marker.md) | PDF pile → clean Markdown, per-batch | not tested yet | handbook from official docs; model weights free under $5M revenue |
| [GoatCounter](goatcounter.md) | Privacy-friendly site stats, no cookies | tested 2026-12-07 (v2.7.0, 61 MB RAM idle) | add-on to an existing install |
| [RAGFlow](ragflow.md) | Company knowledge base: ask your own documents, answers with citations | not tested yet | handbook from official docs; needs 4 CPU / 16 GB RAM, Docker |
| [mailcow](mailcow.md) | Full company mail server: mailboxes, webmail, calendar, spam filter | not tested yet | handbook from official docs; needs a domain + port 25 open |
| [authentik](authentik.md) | One login (SSO) for Gitea, ONLYOFFICE, Bitwarden and more | not tested yet | handbook from official docs; add-on to the office stack |
| [Dokploy](dokploy.md) | One dashboard to deploy and watch every client install (PaaS) | not tested yet | handbook from official docs; needs Docker, a VPS; management layer for the MSP line |
| [Gatus](gatus.md) | Live status page + alerts on every install | not tested yet | handbook from official docs; add-on to any install, near-zero cost |
| [Nextcloud](nextcloud.md) | Your own file cloud: files, calendar, contacts, video calls | not tested yet | handbook from official docs; official All-in-One install, needs Docker + a domain |
| [Glance](glance.md) | Team homepage: feeds, server stats and Docker status on one page | not tested yet | handbook from official docs; add-on for teams that already have a server |
| [LocalAI](localai.md) | Local AI workbench: chat, voice, images, document Q&A, team quotas | not tested yet | handbook from official docs; upgrade path for the $149 local-AI service |
| [LiteLLM](litellm.md) | One gateway for every model: virtual keys, spend tracking, fallbacks | not tested yet | handbook from official docs; billing-gateway add-on to the local-AI service |
| [Delivery standard](delivery-standard.md) | Portainer + Prometheus on every install: client manages containers, alerts before downtime | not tested yet | handbook from official docs; standard piece, not a standalone sale |
| [LibreChat](librechat.md) | One chat page for every model: Agents, MCP, multi-user | not tested yet | handbook from official docs; front-end upgrade for the $149 local-AI service |
| [vLLM](vllm.md) | High-throughput LLM serving: OpenAI-compatible API, many users at once | not tested yet | handbook from official docs; needs a GPU; performance tier for the local-AI service |
| [OpenSign](opensign.md) | Free e-signing: contracts, templates, audit trail | not tested yet | handbook from official docs; signing module for the office stack; AGPL-3.0 per README, GitHub field NOASSERTION |
| [Tailscale](tailscale.md) | Private mesh network: every device on one secure LAN, no public ports | not tested yet | handbook from official docs; security layer for all three services; BSD-3-Clause, Personal plan non-commercial |
| [Caddy](caddy.md) | Automatic-HTTPS web server and reverse proxy, config in a few lines | not tested yet | handbook from official docs; delivery-standard alternative to Nginx Proxy Manager; Apache-2.0 |
| [Typebot](typebot.md) | Lead-capture chatbot for the client's website, drag-and-drop builder | not tested yet | handbook from official docs; lead-capture layer for the local-AI service; Functional Source License, read before selling |
| [Quivr](quivr.md) | Content search + alerts: new documents in, pinged when they match your rules | not tested yet | handbook from official docs; monitoring layer for watchlists (suppliers, competitors, regulators); MIT |
| [Khoj](khoj.md) | Personal AI that answers from your own notes and documents | not tested yet | handbook from official docs; question layer for the local-AI and notes services; AGPL-3.0, one install per client |
| [Postiz](postiz.md) | Schedule one post to every social account from one dashboard | not tested yet | handbook from official docs; "post everywhere, once a week" setup for shops and exporters; AGPL-3.0, one install per client |
| [Langfuse](langfuse.md) | Every AI call traced, evaluated and costed in one place | not tested yet | handbook from official docs; "prove your AI works" add-on for the local-AI service; MIT core, `ee/` folders under enterprise licence |
| [Beszel](beszel.md) | One light page watching every server: history, containers, disk health, alerts | not tested yet | handbook from official docs; delivery-standard monitoring piece, hub + tiny agents; MIT |
| [Authelia](authelia.md) | One login + two-step check in front of every self-hosted app | not tested yet | handbook from official docs; lighter SSO alternative to authentik for the office stack; Apache-2.0 |

Measured times are collected in [TIMINGS.md](TIMINGS.md). Every problem I hit is in [TROUBLESHOOTING.md](TROUBLESHOOTING.md), also as searchable data in [errors.json](errors.json) and a filterable page, [errors.html](errors.html).

More pages get added as I test them. Paid setup details: [services.md](services.md).
