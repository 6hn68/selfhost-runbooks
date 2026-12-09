# LibreChat — the chat front end that turns the local-AI install into a product

LibreChat is a self-hosted AI chat platform: one web page for OpenAI, Claude, Gemini, DeepSeek and local models, with Agents, Subagents, MCP tools, a code interpreter, web search, file chat, voice and image generation, and multi-user access with an admin panel. Version 0.8.9 adds Chat Projects, passkeys, Agent Channels (Slack), background responses and resumable streams.

- Source: https://github.com/danny-avila/LibreChat (now LibreChat-AI/LibreChat), 48,022 stars, MIT, checked 2026-12-09
- License note: MIT. Selling installs is fine: we install the unmodified upstream on the client's own machine. The client's model API keys belong to the client — never store a client's keys, and never pay for a client's API use out of our own account.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-09

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid upgrade. Do not price it until one real install has run.

## Why this one matters now

The current A service is "install a model + a chat page + an OpenAI-compatible API". The client actually lives in the chat page, and the chat page is the thinnest part of what we sell. LibreChat is the front end that makes the same install feel like a product instead of a demo: switch models mid-chat, build no-code Agents with MCP tools, give each staff member their own login, and let the boss manage users and permissions from an admin panel. Same install visit, visibly more product — this is the piece that lets the A service hold its $149 price and justify an extra charge per user or per model, instead of racing the ¥39-per-install sellers down.

## What the official docs say

From the repo README, LibreChat ships as Docker Compose stacks for one-command setup (the repo has `docker-compose.yml`, `deploy-compose.yml` and `.env.example`). The admin panel is bundled with the Compose stacks: manage users, groups, roles and configuration overrides from the browser, without redeploying. Custom endpoints take any OpenAI-compatible API with no proxy required, so a local model (Ollama, llama.cpp, LocalAI, vLLM) sits next to cloud models in the same dropdown. Agents support MCP servers, file search, code execution and Skills (`SKILL.md` bundles).

Two things the README does not spell out that matter for a paid install:

- LibreChat is the front end, not the model. The client still needs a model behind it — a local engine (the A service itself) or cloud API keys they pay for. The paid install is "front end + model + accounts", not just the front end.
- The first account and the admin role need confirming on a real install: the check list below includes verifying who becomes admin and how roles limit what a user can see and spend. Do not promise per-user spend limits until that is verified working.

## What to check on a real install (before this becomes a paid service)

1. `docker compose up -d` on the test box: does it start, and how long to the first chat answer?
2. First account: who becomes admin, and can roles actually limit models and features per user?
3. Connect one local model (via the A service's OpenAI-compatible endpoint) and one cloud model: can both be used from the same page, and can you switch mid-chat?
4. Build one Agent with a single MCP tool and a preset prompt: does it run, and can it be shared with one user group only?
5. Upload a file and ask questions about it; try one code-interpreter task.
6. RAM/CPU at idle and under one chat session, on the 4 vCPU / 8 GB test box with no GPU.
7. How the data directory (MongoDB) is backed up and restored — the restore step has to be documented before any client install.

## If this becomes a paid setup

- Buyer: the same small teams as the A service, plus any team that wants one chat page for every model they pay for — a studio, a shop, a training company.
- Sell: as the upgraded A service ("local AI workbench with a proper front end"), base $149 unchanged, with an extra charge per user seat or per connected model once the first real install has run. Price not set until then. The pitch is one line: your whole team gets one chat page for every AI you use, on your own server, with no monthly bill to OpenAI for the software itself.
