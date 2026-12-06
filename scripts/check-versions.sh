#!/usr/bin/env bash
# check-versions.sh: compare the versions pinned in our runbooks against
# the latest upstream releases. Prints drift, exits 0 either way.
# Run weekly. Needs curl only (no auth, no jq).
set -u

api_tag() { # $1 = owner/repo -> latest release tag
  curl -s --max-time 30 "https://api.github.com/repos/$1/releases/latest" \
    | grep -o '"tag_name": *"[^"]*"' | head -1 | sed 's/.*: *"\([^"]*\)"/\1/'
}

latest_numbered_llama() { # newest bNNNNN build (binaries live here, not on the "latest" tag)
  curl -s --max-time 30 "https://api.github.com/repos/ggml-org/llama.cpp/releases?per_page=10" \
    | grep -o '"tag_name": *"b[0-9]*"' | head -1 | sed 's/.*: *"\([^"]*\)"/\1/'
}

echo "== Gitea =="
RUNBOOK_GITEA=$(grep -o 'Gitea [0-9][0-9.]*' gitea.md | head -1 | awk '{print $2}')
LATEST_GITEA=$(api_tag go-gitea/gitea)
LATEST_GITEA="${LATEST_GITEA#v}"
echo "runbook: $RUNBOOK_GITEA | latest upstream: ${LATEST_GITEA:-unknown}"
if [ -n "$LATEST_GITEA" ] && [ "$RUNBOOK_GITEA" = "$LATEST_GITEA" ]; then
  echo "drift: none"
elif [ -n "$LATEST_GITEA" ]; then
  echo "drift: runbook is behind (runbook $RUNBOOK_GITEA, latest $LATEST_GITEA)"
else
  echo "drift: could not check (network or API limit?)"
fi

echo "== llama.cpp =="
RUNBOOK_LLAMA=$(grep -o 'release b[0-9]*' llama-cpp.md | head -1 | awk '{print $2}')
LATEST_TAG=$(api_tag ggml-org/llama.cpp)
LATEST_BUILD=$(latest_numbered_llama)
echo "runbook: $RUNBOOK_LLAMA | latest tag: ${LATEST_TAG:-unknown} | latest numbered build: ${LATEST_BUILD:-unknown}"
if [ -n "$LATEST_BUILD" ] && [ "$RUNBOOK_LLAMA" = "$LATEST_BUILD" ]; then
  echo "drift: none"
elif [ -n "$LATEST_BUILD" ]; then
  echo "drift: runbook is behind (runbook $RUNBOOK_LLAMA, latest build $LATEST_BUILD)"
  echo "note: the '$LATEST_TAG' tag ships no Linux binaries; numbered builds (bNNNNN) are where the binaries live."
else
  echo "drift: could not check (network or API limit?)"
fi

echo "== Download links still alive? =="
for url in \
  "https://github.com/ggml-org/llama.cpp/releases/download/${RUNBOOK_LLAMA}/llama-${RUNBOOK_LLAMA}-bin-ubuntu-x64.tar.gz" \
  "https://dl.gitea.com/gitea/${RUNBOOK_GITEA}/gitea-${RUNBOOK_GITEA}-linux-amd64" ; do
  code=$(curl -s -o /dev/null -w '%{http_code}' -I --max-time 30 -L "$url")
  echo "$code $url"
done
