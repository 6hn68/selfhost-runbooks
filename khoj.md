# Khoj — the personal AI that lives on your own notes

Khoj is a personal AI app that answers from your own documents and the web. Chat with any local or online LLM (llama, qwen, gemma, mistral, GPT, Claude, Gemini, DeepSeek), get answers from your docs — including images, PDFs, Markdown, org-mode, Word and Notion files — and reach it from the browser, Obsidian, Emacs, desktop, phone or WhatsApp. You can create agents with custom knowledge, persona, chat model and tools, automate repetitive research, and get personal newsletters and smart notifications delivered to your inbox. The project also ships Pipali, an open-source AI coworker that runs on your own computer.

- Source: https://github.com/khoj-ai/khoj, 38,420 stars, AGPL-3.0, checked 2026-12-11
- License note: AGPL-3.0. Selling installs is fine — we install the unmodified app on the client's own machine, one client per install, and charge for the setup. What AGPL-3.0 forbids is the other shape: running one shared Khoj for many paying customers and keeping the code closed. Never sell multi-tenant "Khoj hosting". If a client asks for one login for the whole team, each person gets their own install or we check with the project first.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-11

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real install has run.

## Why this one matters now

The local-AI service ($149) today sells a chat page plus an API — a model with no memory of the buyer. Khoj is the upgrade that makes that model useful: it reads the buyer's own notes, PDFs and chat history and answers from them, and it shows up where the buyer already lives (Obsidian, WhatsApp, phone). It also fits the notes-and-contacts service (C, $149): Standard Notes syncs the notes, Monica keeps the contacts, and Khoj is the layer that lets the buyer ask questions across both. The three pieces together answer the question the C service could not answer on its own: "what did I write about this client, and what should I do next?" The AGPL line is the only thing to respect — one install per client, no shared hosting — and that line is already how all three services are sold.

## What the official docs say

From the repo README, Khoj is open-source and self-hostable, "always". There is a Docker image (ghcr.io/khoj-ai/khoj, built by the repo's dockerize workflow) and a PyPI package (`khoj`). The docs site is docs.khoj.dev; there is also a hosted app at app.khoj.dev for people who do not want to self-host — we never sell the hosted app, we sell the self-hosted install. The README lists the clients (browser, Obsidian, Emacs, desktop, phone, WhatsApp) and the agent/automation features (custom agents, scheduled automations, personal newsletters, smart notifications), and links a benchmarks post on retrieval and reasoning quality.

What the README does not spell out, and what matters for a paid install: the README never gives a one-command install in its first screen — the Docker image and the pip package are both real paths, but the exact compose file and the first-run setup (admin account, model choice, which folders to index) live in the docs, not the README. The first real install has to record which path was used and how long indexing a real folder of documents takes on CPU-only hardware, because the buyer will ask "how long until it knows my files?" and the honest answer has to come from a run, not a guess.

## What to check on a real install (before this becomes a paid service)

1. Docker image on a CPU-only machine: how long from `docker run` to the first answer, and how much RAM does it hold at idle?
2. Point it at a real folder of mixed files (PDF, Markdown, Word): how long does the first index take, and does a scanned PDF with no text layer get skipped or fail loudly?
3. Ask a question whose answer is only in one document: does the answer cite the right file, and does it say so when the answer is not in the docs?
4. Agents: create one agent with a custom persona and a restricted knowledge set — does it stay inside that set?
5. Automations: schedule one daily research task (a short newsletter from chosen sources) — does it arrive, and what does it cost in model calls?
6. Obsidian and WhatsApp clients: do both connect to the same self-hosted instance, and what breaks when the server is off?
7. Upgrade path: when Khoj releases a new version, does the index survive an upgrade, or does it rebuild from scratch?

## If this becomes a paid setup

- Buyer: buyers of the local-AI service who want the model to know their files, and buyers of the notes-and-contacts service who want to ask questions across their notes instead of just syncing them.
- Sell: as the "your AI knows your files" upgrade to the $149 local-AI service, and as the question layer on top of the $149 notes service — priced per install once the first real setup has run. Price not set until then. The pitch is one line: your AI stops being a blank chat page and starts answering from your own documents.
