# Langfuse — see every AI call your app makes, and what it cost

Langfuse is an open-source AI engineering platform for agent evals and observability. One place records every AI call your company makes and every agent your teams build: traces you can inspect and debug, prompt and skill versions, evaluations, an AI gateway with per-user keys and spend tracking, and metrics dashboards. There is a managed Langfuse Cloud and a self-hosted edition in this repo that you deploy on your own infrastructure. It is built on OpenTelemetry, so apps already instrumented with OpenTelemetry, the Python/JS SDKs, LangChain, LlamaIndex, LiteLLM or the Vercel AI SDK can send traces to it.

- Source: https://github.com/langfuse/langfuse, 38,521 stars, MIT except the `ee` folders, checked 2026-12-12
- License note: the README license section says "This repository is MIT licensed, except for the `ee` folders." The `ee/` folders (including `web/src/ee/`, `worker/src/ee/`, `packages/shared/src/server/ee/`) are under the Langfuse Enterprise License: production use needs a valid enterprise licence, development and testing do not. Selling installs of the MIT core is fine; never enable or resell the EE features without the client's own enterprise licence, and say so in the handover.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-12

No install has been run yet. The checks in "What to check on a real install" are the gate before this becomes a paid add-on. Do not price it until one real install has run with real traces flowing into it.

## Why this one matters now

The local-AI service already sells the model and the chat page; LiteLLM added the gateway and spend tracking. The next question a paying client asks is "is it answering well, and where does it break?" — and today there is no honest answer, only anecdotes. Langfuse is the piece that turns that into data: every call traced, bad answers found by evaluation instead of by complaint, prompt changes versioned instead of pasted over. It also overlaps LiteLLM's gateway on purpose — one of the two becomes the standard, and the first real install decides which. For our own work it is the same story: agent runs that cost money should leave a trace someone can audit.

## What the official docs say

From the repo README, Langfuse is "an open source AI engineering platform for agent evals and observability", with Langfuse Cloud as the managed option and self-hosting via Docker Compose on a single machine or VM (the README says minutes), Kubernetes Helm as the preferred production deployment, and Terraform templates for AWS, Azure and GCP. Core features listed: AI observability on OpenTelemetry, prompt management with versioning and a playground, skill management (beta), evaluations (LLM-as-a-judge, code evaluators, user feedback, datasets and experiments), an AI gateway with central provider credentials and per-user spend, and metrics dashboards with alerts.

What the README does not spell out, and what matters for a paid install: the self-hosted stack is several services (web, worker, database, ClickHouse, Redis, object storage), so "minutes" is the demo, not a backed-up production install — the first real install has to record idle RAM, disk growth per thousand traces, and what the backup story is. Traces also contain the client's prompts and answers, which is exactly the data the local-AI pitch promises stays home; retention and who can see traces belong in the handover, in writing.

## What to check on a real install (before this becomes a paid service)

1. Docker Compose install on a Docker machine: how long from clone to the first trace visible in the UI, and what does the stack need (RAM, disk, services)?
2. Send traces from a real local model call (Ollama or LiteLLM in front): does the trace show prompt, answer, latency and token counts correctly?
3. Prompt management: change a prompt version, does the app pick it up without a redeploy, and can it roll back?
4. Evaluation: run one LLM-as-a-judge check over a small dataset — how long does it take, what does it cost in model calls, and does it catch a deliberately bad answer?
5. AI gateway vs LiteLLM: route the same calls through both, compare per-user spend reporting and setup effort, then pick one standard.
6. Data growth and backup: after a day of traces, how much disk is used, and can the whole stack be backed up and restored on a second machine?
7. EE boundary: confirm the MIT core install never prompts for or silently enables enterprise features, and list what the client would need an EE licence for.

## If this becomes a paid setup

- Buyer: buyers of the local-AI service whose team actually uses it daily and now asks whether the answers are good and what each person spends — and small teams running agents on paid APIs who want traces and evals without sending prompts to a third-party cloud.
- Sell: as the "prove your AI works" add-on to the $149 local-AI service — install plus wiring the client's app or gateway so traces flow, plus one evaluation set built from their real questions as the handover proof — priced per install once the first real setup has run. Price not set until then. The pitch is one line: every AI call recorded, every bad answer findable, every prompt change reversible.
