# LocalAI — the whole local AI stack in one install

LocalAI is an OpenAI-compatible local AI engine: chat, image generation, speech-to-text, text-to-speech, video and knowledge-base Q&A, all running on the client's own machine. Any existing AI software that talks to the OpenAI API can point at it without code changes. It runs without a GPU (slower) and faster with one. It also ships team features the current A service does not have: multiple users, per-user quotas, shared folders and a plugin marketplace (Office, email, calendar).

- Source: https://github.com/mudler/LocalAI (50,751 stars, MIT, checked 2026-12-08)
- License note: MIT. Selling installs is fine: we install the unmodified upstream on the client's own machine. Model weights each carry their own license — check the license of every model before a commercial install.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-08

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid upgrade. Do not price it until one real install has run.

## Why this one matters now

The current A service is "install llama.cpp + a chat page + an OpenAI-compatible API". That is one model doing text chat. LocalAI turns the same job into "an AI workbench your whole team can use on day one": chat plus voice, images and document Q&A, with per-person quotas so the boss can see who uses what. Same install visit, visibly more product — this is the upgrade that lets the A service hold its $149 price against the ¥39-per-install sellers instead of racing them down.

## What the official docs say

From the repo README, the install is one command:

```bash
docker compose up -d
```

Models come from Hugging Face (free downloads). LocalAI supports 80+ backends, so one install can serve text, image, audio and embedding models behind the same OpenAI-compatible endpoints. Team features (multi-user, quotas, shared folders, plugins) are built in.

Two things the README does not spell out that matter for a paid install:

- The client's hardware decides what actually runs. A 7B text model is the realistic floor for a CPU-only box; image and video models need a GPU with enough VRAM. Verify the hardware before promising a feature list — the fit check exists for exactly this.
- LocalAI is the engine, not the whole product. The client still needs a chat front end, a model-picking policy (which model for which job) and a backup story for their documents and chat history. Those are part of the paid install, not something LocalAI ships.

## What to check on a real install (before this becomes a paid service)

1. `docker compose up -d` on the test box: does it start, and how long to the first chat answer with a 7B-class model?
2. Chat + upload a PDF and ask it questions: does the built-in knowledge-base Q&A work out of the box, or does it need extra setup?
3. Voice in and out (speech-to-text, text-to-speech) and one image generation: which of these work CPU-only, and which need a GPU?
4. Multi-user: create two users with different quotas, confirm the quota actually limits use.
5. Point an existing OpenAI-API client at it with no code change: does it answer?
6. RAM/CPU at idle and under one chat session, on the 4 vCPU / 8 GB test box with no GPU.
7. How models are updated and how the data directory is backed up — the restore step has to be documented before any client install.

## If this becomes a paid setup

- Buyer: the same small teams as the A service, plus teams that want more than text chat — a studio that wants voice notes transcribed, a shop that wants product photos generated, a team that wants to ask questions of its own documents.
- Sell: as the upgraded A service ("local AI workbench" instead of "local chat"), same $149 starting price, or as an upgrade to an existing llama.cpp install. Price not set until the first real install runs. The pitch is one line: your whole team gets ChatGPT-style chat, voice, images and document Q&A, on your own server, with no monthly bill to OpenAI.
