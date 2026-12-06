# RAGFlow — company knowledge base: ask your own documents, answers with citations

RAGFlow is an open-source RAG engine: upload a pile of company documents (PDF, Word, Excel, scans, web pages), it parses and chunks them, and staff ask questions in plain language and get answers with the exact source passages cited. The selling point over a generic chatbot is accuracy on your own documents — it is built for document-heavy retrieval, not chat.

- Source: https://github.com/infiniflow/ragflow (95,200 stars, Apache-2.0, checked 2026-12-06)
- Official cloud plan exists at cloud.ragflow.io. This page is the self-host route.
- License note: Apache-2.0. Selling installs is fine; no copyleft on the service.

## Status: handbook written from official docs, NOT yet tested on my box

My test box has no Docker and only 8 GB RAM; RAGFlow's documented minimum is 4 CPU / 16 GB RAM / 50 GB disk. I have not run the steps below end to end. Do not sell this as tested until someone runs it on a real install and fills in the timings.

## What the official docs say

From the repo README (v1.0.0, released 2026-11-06):

```bash
git clone https://github.com/infiniflow/ragflow.git
cd ragflow/docker
git checkout v1.0.0
docker compose -f docker-compose.yml up -d
curl -f http://localhost/api/v1/system/healthz   # HTTP 200 means ready
```

Then open `http://IP_OF_YOUR_MACHINE` in a browser (port 80 by default) and add a chat model, an embedding model, and a reranker on the model-provider page (API key + service address). It works with cloud models over an OpenAI-compatible API as well as local models — no GPU required for the CPU path.

Two gotchas from the README:

- If the install uses Elasticsearch, set `vm.max_map_count` to at least 262144 on the Docker host first (`sysctl -w vm.max_map_count=262144`), or Elasticsearch restart-loops. (With the Infinity engine this step is usually unnecessary.)
- Never change the embedding model after a knowledge base is built — the vector spaces differ and retrieval turns to noise.

## What to check on a real install (before this becomes a paid service)

1. Does `docker compose up -d` finish on a 4 vCPU / 16 GB box, and how long does the first pull + first document parse take?
2. With a 100-page Chinese PDF, how good are the answers — and does the citation point at the right page?
3. Which model setup to standardize on: cloud API (buyer pays per token) or local Ollama (slower, zero token cost)?
4. Multi-user story: one admin account becomes the first account; how do staff accounts and per-department datasets work?
5. Backup story: MySQL + Elasticsearch/MinIO data — what to dump, and does a restore bring the knowledge bases back?

## If this becomes a paid setup

- Buyer: small companies with piles of manuals, contracts, product docs, or SOPs that staff keep re-asking about — the same buyer as the local-AI pack, one step up in price.
- Sell: one-time install on the buyer's own server or VPS, their documents loaded, first knowledge base tested with 10 of their real questions, staff shown how to upload. Price not set yet — set it after the first real install. This is the natural upsell to the $149 local-AI setup: local chat answers from the model, RAGFlow answers from their documents.
