# Quivr — the watchtower: new content in, search and alerts out

Quivr is an open-source engine that turns incoming documents and images into search and alerts. You send content through an HTTP API or connect a source and let it collect; plugins read file formats, prepare content for search, and check new documents against your alert rules. Search runs when you ask; alerts check new content as it becomes searchable. The team behind it is The Vibe Company, and the current README describes it as a pipeline: source connectors → normalizers → embedding → one shared index → search and alerts.

- Source: https://github.com/QuivrHQ/quivr, 39,689 stars, MIT, checked 2026-12-11
- License note: MIT. Selling installs is fine: we install the unmodified engine on the client's own machine and charge for the setup and the alert rules, not for the software. Note the repo moved under a new org (the README clone URL now points at The-Vibe-Company/quivr) — use the QuivrHQ link above, which still resolves, and confirm the clone URL on the day of install.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-11

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real install has run.

## Why this one matters now

Two lines of work already live on watching things: the inquiry watch (new DMs, comments, RFQs) and the daily info-gap sweep (new policies, funding news, new posts). Both are manual checks on a schedule. Quivr is the piece that turns that watching into a machine: point it at the sources, write alert rules for the phrases that matter ("RFQ", a competitor's name, a policy keyword), and it tells you when something new matches instead of you re-reading the same pages. For a client the pitch is the same shape in their world: watch their suppliers, their competitors' changelogs, their industry's regulators, and get pinged the hour something changes. It is also the only candidate in the catalogue that is a monitoring engine rather than another app to open — it earns its keep by saving checks, not by adding one.

## What the official docs say

From the repo README, a local checkout needs Linux x86-64 or macOS on Apple Silicon, Git, Make, Docker with Compose v2, the Go version in go.mod, Python 3.12 with venv, curl and jq. On macOS you enable x86-64 emulation for the embedding container in Docker Desktop. Launch is `git clone https://github.com/The-Vibe-Company/quivr.git`, `cd quivr`, `make dev`, then `eval "$(make -s env)"`; `make down` stops the stack and keeps its data. Published images and cloud deployment are covered in the "Launch Quivr" docs page. The docs site splits into Overview, Get started, Guides (add content, connect a source, watch a topic), Plugins (choose plugins for an installation), Operate (install, secure, maintain), Build a plugin, and Reference (configuration, API fields).

What the README does not spell out, and what matters for a paid install: the alerting is only as good as the rules you write, and the embedding container is the heavy part — the test box has no Docker and no GPU, so the first real install needs a Docker-capable machine and a note of how long the first index takes to build. Also, the project pivoted: older write-ups describe Quivr as a "second brain" chat app; the current README is a search-and-alerts engine. Do not sell the old second-brain story — sell search plus alerts, and show the client the docs page, not a 2024 blog post.

## What to check on a real install (before this becomes a paid service)

1. `make dev` on a Docker machine: how long from clone to a first search returning a passage, and how much RAM does the embedding container actually take?
2. Add one article through the API and one through a connected source: does the same query find both, and how long until each becomes searchable?
3. Write one alert rule (a keyword plus a source): does a new matching document trigger it, and where does the alert land?
4. Plugins: which file formats are readable out of the box (PDF, images, markdown), and what breaks on a scanned PDF with no text layer?
5. `make down` and back up: does the index survive a restart, and what exactly needs backing up (volumes, config)?
6. Multi-user: can two people have separate alert rules on one install, or is it effectively single-tenant?
7. What happens when the embedding model or a plugin updates — does the index need a rebuild, and how long does that take?

## If this becomes a paid setup

- Buyer: any client who already pays for watching — procurement teams tracking suppliers, small exporters tracking buyers and competitors, and our own ops first (inquiry watch and info-gap sweep are the dogfood case).
- Sell: as a monitoring add-on ("your watchlist, checked by a machine, pinged the hour it changes"), priced per install plus per watchlist once the first real setup has run. Price not set until then. The pitch is one line: you stop re-reading the same pages — the machine reads them and only taps you when something new matches.
