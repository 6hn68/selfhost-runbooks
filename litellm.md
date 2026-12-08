# LiteLLM — one gateway for every model a team pays for

LiteLLM is a universal adapter for large models: OpenAI, Claude, Gemini and Chinese models all speak different APIs, and LiteLLM makes them look like one. Run as a gateway it also hands out virtual keys per person, records how much each person spent, picks a cheaper model automatically, and applies rate limits. Local models and cloud models can be mixed behind the same endpoint.

- Source: https://github.com/BerriAI/litellm (64,737 stars, checked 2026-12-08)
- License note: core is MIT (everything outside the `litellm/enterprise/` directory). Enterprise-directory features carry a separate commercial license — do not sell those as open source.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-08

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real install has run.

## Why this one matters now

Teams that use AI do not use one model: they pay OpenAI for one job, Claude for another, a local model for private documents. Nobody sees the total bill, and nobody knows which model is the cheapest for each job. A LiteLLM gateway is the add-on that answers "who spent what, and what could we have saved" — and it is the natural reason for a client to keep paying a yearly upkeep fee. It also pairs with LocalAI: the gateway routes private questions to the local model and the rest to the cloud, through one address.

## What the official docs say

From the repo README:

```bash
pip install litellm
litellm --model gpt-4o
```

That starts the gateway. Virtual keys, per-key spend tracking, model fallbacks and rate limiting are gateway features. The client keeps their own API keys; the gateway only routes through them.

Two things the README does not spell out that matter for a paid install:

- Whoever runs the gateway can see the API keys that pass through it. The install contract must say the keys stay the client's, the gateway runs on the client's machine, and we keep no copy. This is a trust point, not a technical one — say it before the install, not after.
- Upstream models change prices and APIs. A gateway that worked in December can break or get more expensive in January. The upkeep fee covers watching for that; a one-off install does not.

## What to check on a real install (before this becomes a paid service)

1. Gateway up with two models (one OpenAI-style, one Chinese model): does one client call work through the same endpoint for both?
2. Virtual keys: issue one key per person, confirm spend tracking records each key separately.
3. Fallback: kill the primary model entry and confirm requests fall over to the backup instead of failing.
4. Mix a local model (LocalAI endpoint) with a cloud model behind the same gateway: does routing by model name work?
5. Produce the "what your team could save per month" sheet from real tracked spend — the number that justifies the add-on price.
6. Backup and restore of the gateway config and key database.

## If this becomes a paid setup

- Buyer: any small team already paying for two or more AI services, or any A-service client who also uses cloud models. The buyer is usually the boss who sees the AI bill, not the developer.
- Sell: as an add-on to the A service ("one bill, one door for every model"), or standalone as a team AI billing gateway. Price not set until the first real install runs. The pitch is one line: one address for every model you pay for, and a monthly sheet that shows who spent what.
