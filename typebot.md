# Typebot — the lead-capture chatbot that turns the local-AI install into a website that talks back

Typebot is a visual chatbot builder you can self-host: drag 34+ building blocks (text, image, video, buttons, date picker, file picker, payment via Stripe, conditional branching, JavaScript, A/B testing) into a flow, embed it on any website or app as a container, popup or chat bubble, and collect the results in real time with drop-off and completion analytics and CSV export. Integrations include webhooks, OpenAI, Google Sheets, Google Analytics, Meta Pixel, Zapier, Make and Chatwoot.

- Source: https://github.com/baptisteArno/typebot.io, 10,707 stars, checked 2026-12-10
- License note: Functional Source License (FSL) — fair source, NOT an open-source license. GitHub's license field shows Other (NOASSERTION); the README says "Typebot's code is protected under a Functional Source License". FSL forbids using the software to offer a competing hosted service. Installing one unmodified instance for one client's own use and charging for the install is generally outside that ban — but read the LICENSE file in the repo before taking any paid Typebot job, and never sell "Typebot hosting" as a multi-tenant service. Do not rely on this paragraph; the LICENSE file is the authority.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-10

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real chatbot has run end to end.

## Why this one matters now

The A service sells "a model on your own machine" — but the client who buys it still has the same problem as before: their website does not talk to visitors. Typebot is the piece that connects the two: a chatbot on the client's own website, backed by their own local model through the OpenAI integration, that chats with visitors and collects bookings and contact details. It turns the local-AI install from a back-office tool into the front door of the client's business — and it is the first add-on in the catalogue whose value the client can see in their own inbox (a lead arrived) instead of in a dashboard. The natural first customers are the ones already in the pipeline: clinics, law firms, training companies — any business whose website currently just sits there.

## What the official docs say

From the repo README: the fastest start is the official cloud (the founder is explicit that cloud revenue funds development), and self-hosting instructions live in the docs; the repo ships `docker-compose.yml`, `docker-compose.build.yml` and `docker-compose.dev.yml`. The embed library is dependency-free (no iframe), and results can be exported to CSV. Two things the README does not spell out that matter for a paid install:

- The chatbot is the front end, not the brain. Smart answers need a model behind it — the client's own local model (the A service) via the OpenAI integration, or cloud API keys the client pays for. The paid job is "bot + model + conversation design", not just the bot.
- Visitor data is the client's data. The results (names, phone numbers, appointment requests) land in the client's database — the contract must say who owns that data, where it lives, and that we keep no copy.

## What to check on a real install (before this becomes a paid service)

1. `docker compose up -d`: does it start, and how long to a working builder page?
2. Build a 3-step lead-capture bot (ask name → ask phone → offer a time slot): can it be embedded on a test page as a bubble, and does a full conversation complete?
3. Results: does the conversation show up in the results table, and does CSV export contain every field?
4. Connect the A service's OpenAI-compatible endpoint as the model: does the bot answer open questions from the local model, and what breaks when the model is slow?
5. Conditional branching and A/B testing: can one flow split on an answer (e.g. "new patient" vs "returning"), and can two greetings be tested against each other?
6. Theme: can the bot be restyled to match a client's brand (fonts, colours, roundness) without custom CSS?
7. Data and backup: where do results live, and how are they backed up and restored — the restore step has to be documented before any client install.

## If this becomes a paid setup

- Buyer: clinics, law firms, training companies, e-commerce sites — any small business whose website should be collecting leads instead of just displaying an address.
- Sell: as the lead-capture layer on top of the A service ("your website chats with visitors and books them in, on your own server, with your own model"), priced per bot plus conversation-design fee once the first real install has run. Price not set until then. The pitch is one line: your website starts answering visitors and collecting bookings while you are busy, and every lead stays on your own server.
