# llama.cpp: local chat and API on a CPU-only box

Tested 2026-12-04 with release b12973, model Qwen2.5-0.5B-Instruct Q4_K_M (491 MB).

## Steps

```bash
mkdir llama && cd llama
curl -L -o llama.tgz https://github.com/ggml-org/llama.cpp/releases/download/b12973/llama-b12973-bin-ubuntu-x64.tar.gz
tar xzf llama.tgz
curl -L -o model.gguf https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/qwen2.5-0.5b-instruct-q4_k_m.gguf
./llama-b12973/llama-server -m model.gguf --host 127.0.0.1 --port 18080 -t 3 -c 2048
```

Open http://127.0.0.1:18080 for the built-in chat page. The same port answers OpenAI-style requests:

```bash
curl http://127.0.0.1:18080/v1/chat/completions -H 'Content-Type: application/json' \
  -d '{"messages":[{"role":"user","content":"In one sentence, what is a hard spend cap?"}],"max_tokens":60}'
```

## What I measured

- Download of binary (24 MB) + model (491 MB) + start + first answer: 53 seconds
- Prompt: ~29 tokens/s. Generation: ~6 tokens/s on 3 threads, no GPU
- The 0.5B model is fine for short answers and testing. For real work pick a 3B–8B model; expect it to be several times slower on CPU

## Gotchas

- Release page "latest" (v1.1.0 at the time) had no Linux binaries attached. The numbered builds (bNNNNN) do. Pick `llama-bNNNNN-bin-ubuntu-x64.tar.gz` for CPU.
- If you have an `http_proxy` set, local curl calls go to the proxy. Add `--noproxy '*'` or set `NO_PROXY=127.0.0.1`.
- Bind to 127.0.0.1 unless you put a login or firewall in front. The server has no auth by default (`--api-key` adds a key).
- Model licenses differ (Llama, Qwen, Mistral). Check yours before business use.

---

Rather not do this yourself? I'll set it up on your machine over a screen share: https://6hn68.gumroad.com/l/vheofb
