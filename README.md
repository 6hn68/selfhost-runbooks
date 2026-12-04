# selfhost-runbooks

Short, tested notes for putting common open-source tools on your own machine. Every page says what I ran, on what hardware, how long it took, and what broke on the way.

Test box for these notes: 4 vCPU (capped at 1.5 CPU), 8 GB RAM, Ubuntu 24.04, no GPU, no Docker.

| Tool | What it gives you | Time on the test box | Notes |
|---|---|---|---|
| [llama.cpp](llama-cpp.md) | ChatGPT-style chat + OpenAI-compatible API, fully local | 53 s from download to first answer | 0.5B model, ~6 tokens/s on CPU |
| [Gitea](gitea.md) | Private GitHub-style code hosting | 2 min 38 s | refuses to run as root; git config path gotcha |
| [Monica](monica.md) | Personal CRM: contacts, notes, reminders | about 25 min (mostly downloads) | Composer 10 s connect timeout on slow links; set MONICA_SELF_HOSTED=true |
| [Standard Notes](standard-notes.md) | Encrypted notes sync server | about 15 min | npm package has unpublished deps; fixed with overrides + local Redis |

More pages get added as I test them. If you'd rather have someone do this on your box, see [services.md](services.md).
