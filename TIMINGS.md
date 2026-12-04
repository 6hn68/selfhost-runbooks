# Measured times

All on one test box: 4 vCPU capped at 1.5 CPU, 8 GB RAM, Ubuntu 24.04, no GPU, no Docker, outbound traffic through a slow proxy (26-36 s per TLS handshake). A normal server with a direct connection will be faster on every download step.

| Tool | Version | Start to working | What "working" means | Where the time went |
|---|---|---|---|---|
| llama.cpp | b12973, Qwen2.5-0.5B Q4_K_M | 53 s | first chat answer from the local API | 24 MB binary + 491 MB model download |
| Gitea | 28.4.0, SQLite | 2 min 38 s | push to a new repo, then a fresh clone | two config problems (root user, git config path) |
| Monica | main branch, SQLite | about 25 min | login page returns HTTP 200 | ~13 min of Composer downloads (162 packages), 26 s front-end build |
| Standard Notes | home-server 1.23.9 | about 15 min | `/healthcheck` returns 200 | broken npm publish (8 overrides), Redis built from source in ~2 min |

## Speed of the local model

- llama.cpp on 3 CPU threads, 0.5B model: prompt ~29 tokens/s, generation ~6 tokens/s.
- That is enough for testing and short answers. A 3B-8B model on the same CPU is several times slower; a GPU changes this a lot.

## Not measured yet

ONLYOFFICE Docs, Bitwarden Lite and Netdata officially ship as Docker images and this box has no Docker, so there are no honest numbers for them here. On a customer server they go in with Docker.
