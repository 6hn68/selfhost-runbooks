# Version drift — 2026-12-06

Checked with `scripts/check-versions.sh` (run 2026-12-06). Source: GitHub releases API for both projects, plus a HEAD request on each download link.

## Gitea — no drift

- Runbook ([gitea.md](../gitea.md)) pins 28.4.0.
- Latest upstream release: v28.4.0, published 2026-11-15.
- Download link still alive: `https://dl.gitea.com/gitea/28.4.0/gitea-28.4.0-linux-amd64` → HTTP 200.
- Action: none.

## llama.cpp — runbook behind, but still works

- Runbook ([llama-cpp.md](../llama-cpp.md)) pins b12973.
- Latest tag: v1.1.1 (2026-12-04). That tag ships **no Linux binaries** — its only asset is `nightly-tag.txt`. Same gotcha the runbook already warns about: the "latest" page is not where the binaries live.
- Latest numbered build: b13030 (2026-12-06, 38 assets). Its Linux tarball answers HTTP 200.
- Runbook build b12973 tarball still answers HTTP 200: `https://github.com/ggml-org/llama.cpp/releases/download/b12973/llama-b12973-bin-ubuntu-x64.tar.gz`.
- Action: the runbook still works as written. Next re-test should try b13030 and bump the version if the steps still pass; do not just edit the version number without running it.
