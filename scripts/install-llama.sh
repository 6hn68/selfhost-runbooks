#!/usr/bin/env bash
# DRAFT — untested. Do not run on a production machine.
# install-llama.sh: install llama.cpp + a small chat model on a CPU-only box.
# Steps follow llama-cpp.md (tested 2026-12-04, release b12973, Qwen2.5-0.5B).
# This script is a draft skeleton: it has not been run end to end yet.
# Before first use, run it on a throwaway test box and fix whatever breaks.
set -euo pipefail

VERSION="${VERSION:-b12973}"
MODEL_URL="${MODEL_URL:-https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/qwen2.5-0.5b-instruct-q4_k_m.gguf}"
PORT="${PORT:-18080}"
WORKDIR="${WORKDIR:-$HOME/llama}"

echo "==> DRAFT script. Version: $VERSION. Workdir: $WORKDIR"
mkdir -p "$WORKDIR" && cd "$WORKDIR"

echo "==> 1. Download llama.cpp $VERSION"
curl -L -o llama.tgz "https://github.com/ggml-org/llama.cpp/releases/download/${VERSION}/llama-${VERSION}-bin-ubuntu-x64.tar.gz"
tar xzf llama.tgz

echo "==> 2. Download the model (491 MB)"
curl -L -o model.gguf "$MODEL_URL"

echo "==> 3. Start the server in the background"
"./llama-${VERSION}/llama-server" -m model.gguf --host 127.0.0.1 --port "$PORT" -t 3 -c 2048 > server.log 2>&1 &
SERVER_PID=$!
trap 'kill $SERVER_PID 2>/dev/null || true' EXIT

echo "==> 4. Wait for the server, then ask it one question (self-test)"
for _ in $(seq 1 30); do
  curl -s --noproxy '*' "http://127.0.0.1:${PORT}/health" >/dev/null 2>&1 && break
  sleep 2
done
curl --noproxy '*' "http://127.0.0.1:${PORT}/v1/chat/completions" \
  -H 'Content-Type: application/json' \
  -d '{"messages":[{"role":"user","content":"In one sentence, what is a hard spend cap?"}],"max_tokens":60}'

echo ""
echo "==> First answer printed above. Server log: $WORKDIR/server.log (PID $SERVER_PID)"
echo "==> Stop it with: kill $SERVER_PID"
