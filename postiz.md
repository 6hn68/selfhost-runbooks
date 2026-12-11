# Postiz — one dashboard to schedule every social account

Postiz is a social media management platform for scheduling, automating, and analyzing content. Write once, schedule it to Instagram, YouTube, LinkedIn, Reddit, TikTok, Facebook, Pinterest, X and more, and see how each post did — without opening nine apps. There is a managed cloud version at postiz.com and an open-source edition in this repo that you deploy on your own infrastructure. It also ships AI agents, a public API, a Node.js SDK, an n8n node, and a Make.com integration, so scheduled posts can be driven by other tools instead of by hand.

- Source: https://github.com/gitroomhq/postiz-app, 43,546 stars, AGPL-3.0, checked 2026-12-11
- License note: AGPL-3.0. Selling installs is fine — we install the unmodified edition on the client's own server, one client per install, and charge for the setup. What AGPL-3.0 forbids is the other shape: running one shared Postiz for many paying customers and keeping the code closed. Never sell multi-tenant "Postiz hosting". The client's social accounts connect to their own install with their own API keys; we never hold their logins after handover.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-11

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real install has run. Our own use is the dogfood case first: the daily social posts already go out by hand, so the first install should be ours, scheduling our own posts, before any client is charged.

## Why this one matters now

Two kinds of buyers already exist in our own work. First, small exporters and shops who post every day to find buyers — they know they should post, but posting to five platforms by hand eats the morning, so they post to one and skip the rest. Second, our own operation: daily short videos and posts across Instagram, Facebook, TikTok and more, all scheduled by hand today. Postiz is the piece that turns "post everywhere" from a daily chore into a weekly batch: write the week's posts once, schedule them, and let the machine publish. It is also the first candidate that is not infrastructure — it is a revenue tool for the client, because a shop that posts every day gets found more often than one that posts when it remembers.

## What the official docs say

From the repo README, Postiz is "a social media management platform for scheduling, automating, and analyzing your content", with docs at docs.postiz.com and video tutorials on the Postiz YouTube channel. The README lists the channels (Instagram, YouTube, Dribbble, LinkedIn, Reddit, TikTok, Facebook, Pinterest and more), the AI agents CLI, the public API, the Node.js SDK, the n8n custom node, and the Make.com integration. The repo is the self-hosted edition; Postiz Cloud is the fully managed service for people who do not want to run it themselves — we never sell the cloud plan, we sell the self-hosted install.

What the README does not spell out, and what matters for a paid install: connecting each social account means creating a developer app and an API key on each platform (Meta, TikTok, LinkedIn and the rest), and each platform has its own approval rules and rate limits — the install is the easy half, the account connections are the slow half. The first real install has to record, per platform, how long approval takes and what breaks, because the buyer will ask "when can I post?" and the honest answer depends on the platform, not on us. Also, scheduled posting is not a licence to spam: each platform caps how often a connected app may post, and bulk-posting identical content across accounts is the fastest way to get an account flagged — say that in the handover, in writing.

## What to check on a real install (before this becomes a paid service)

1. Self-hosted install on a Docker machine: how long from clone to the first scheduled post going out, and what does it need (database, Redis, storage)?
2. Connect Instagram, Facebook and TikTok to the same install: how long does each platform's app approval take, and what does each one ask for?
3. Schedule one post to three platforms at once: does it publish to all three, at the right time, with the right image and caption?
4. Analytics: after a post goes out, does Postiz report reach and clicks per platform, or does it only confirm "posted"?
5. AI agents: can an agent draft a post from a short brief and a product photo, and where does the draft wait for a human to approve it?
6. API and n8n: can a post be created from outside Postiz (a form, a sheet, an n8n flow), and does it land in the schedule correctly?
7. Failure mode: if one platform rejects a post (bad format, rate limit), does the rest still go out, and does the owner get told which one failed and why?

## If this becomes a paid setup

- Buyer: small exporters, shops and creators who already post to find customers but only manage one or two platforms by hand — and our own operation first, as the proof that a week's posts can be batched in one sitting.
- Sell: as a "post everywhere, once a week" setup — install plus connecting the client's accounts plus one week of scheduled posts as the handover proof — priced per install once the first real setup has run. Price not set until then. The pitch is one line: write the week's posts once, and every platform publishes them while you do other work.
