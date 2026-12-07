# Version drift — 2026-12-07 (first issue)

Checked with `scripts/check-versions.sh`.

- Gitea: runbook 28.4.0, latest upstream 28.4.0. No drift.
- llama.cpp: runbook b12973, latest numbered build b13042. Drift: runbook is behind by 69 builds. The v1.1.1 tag ships no Linux binaries; numbered builds (bNNNNN) are where the binaries live. Runbook download link for b12973 still returns 200, so the runbook still works, but the "latest" claim is out of date.
- Download links checked alive (200): llama b12973 tarball, Gitea 28.4.0 binary.

Next check: 2026-12-14.
