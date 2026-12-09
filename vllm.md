# vLLM — the inference engine that turns a local model into a service that can take real traffic

vLLM is a fast, high-throughput inference and serving engine for large language models. PagedAttention, continuous batching, chunked prefill and prefix caching let one GPU serve many users at once with low latency; it serves an OpenAI-compatible API (plus Anthropic Messages API and gRPC), supports 200+ Hugging Face model architectures, quantization (FP8, INT8, GPTQ, AWQ and more), structured outputs, tool calling and multi-LoRA. Originally from the Sky Computing Lab at UC Berkeley.

- Source: https://github.com/vllm-project/vllm, 98,554 stars, Apache-2.0, checked 2026-12-09
- License note: Apache-2.0 for vLLM itself. Model weights each carry their own license — Qwen, Llama and the rest are licensed separately, so check the license of every model before a commercial install and never bundle weights as if they were vLLM's.

## Status: NOT YET TESTED — handbook from the repo README, 2026-12-09

No install has been run yet, and the test box has no GPU. The checks in "What to check on a real install" are the gate before this becomes a paid upgrade. Do not price it until one real install has run on a GPU machine.

## Why this one matters now

The A service today is "a model on a box that one person chats with". The moment a team — or a customer-facing app — hits the same model, Ollama-style single serving falls over: one long answer blocks everyone else, and there is no number for how slow it gets. vLLM is the upgrade that turns "a model on a box" into "an API service with measured latency": concurrent requests, a load-test report, and an OpenAI-compatible endpoint that existing software can point at with no code change. That is the thing a paying team actually needs, and it is the reason to charge for a performance tier instead of a flat install fee.

## What the official docs say

From the repo README, install with `uv` (recommended) or `pip`:

```bash
uv pip install vllm
vllm download-kernels  # precompiled kernels for faster startup
```

Serve a model with `vllm serve <model>`. The README lists support for NVIDIA, AMD and Intel GPUs, Google TPUs, Huawei Ascend and more — and x86/ARM CPUs — but serving a real model at usable speed needs a GPU; the CPU path exists, it is not the selling point.

Two things the README does not spell out that matter for a paid install:

- The hardware decides the product. A small model on a small GPU is a different service from a large model on a large GPU, and the price has to follow the hardware. The check list below starts with writing down three hardware tiers before quoting anyone.
- vLLM is the engine, not the whole product. The client still needs a model picked for their job, a front end (LibreChat or their own app), and a backup story. Those are part of the paid install, not something vLLM ships.

## What to check on a real install (before this becomes a paid service)

1. Write down three hardware tiers first (small / mid / large model, VRAM each needs) — can we state from the docs how much VRAM Qwen3-8B needs to serve?
2. On a GPU machine: `vllm serve` one model, measure time-to-first-token and tokens/s for 1, 5 and 20 concurrent requests.
3. Point an existing OpenAI-API client at the vLLM endpoint with no code change: does it answer?
4. Quantization: same model in FP16 vs FP8/INT8 — how much faster, and does answer quality visibly drop on the client's kind of task?
5. Restart behavior: does the service come back up on its own, and how long to first answer after a reboot?
6. RAM/VRAM at idle and under load, and what happens when the GPU runs out of memory mid-request.

## If this becomes a paid setup

- Buyer: teams that already have a GPU server, dev teams, and startups building an AI app on their own models — anyone who has outgrown "one person chatting with Ollama".
- Sell: per project (deploy + tuning + a load-test report), as the advanced tier of the A service. Only sell to clients with a GPU — ask for the card model before quoting. Price not set until the first GPU run has produced real latency numbers. The pitch is one line: your model answers many people at once, through the same API your software already speaks, with a report that proves how fast it is.
