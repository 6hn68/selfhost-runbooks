# Gitea issue reply map (draft, human sends)

Keyword in the issue title -> runbook paragraph to quote. Only for install/setup
questions. Never paste the whole runbook, never pitch in the first reply.

- "install" + "without docker" / "no docker" / "binary" -> gitea.md: binary download,
  "do not run as root", git config path gotcha.
- "systemd" / "service won't start" -> gitea.md: service file section, check
  `journalctl -u gitea` first, then the config path.
- "backup" / "restore" -> gitea.md: nightly backup section; dump command + what to
  copy back.

Rules: one paragraph max, quote the runbook, ask one closed question if the
issue lacks the version number. If the issue is a bug or feature request, skip.
