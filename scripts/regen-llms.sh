#!/usr/bin/env bash
# regen-llms.sh — DRAFT skeleton. Regenerates llms.txt from README.md.
# It NEVER overwrites llms.txt. It writes llms.txt.new next to it;
# a human diffs and moves it over when the new copy looks right.
# Run after any README change that adds, renames, or re-prices a setup.
set -euo pipefail

cd "$(dirname "$0")/.."

OUT="llms.txt.new"
REPO="https://github.com/6hn68/selfhost-runbooks/blob/main"

{
  echo "# selfhost-runbooks"
  echo ""
  echo "> Short, tested notes for putting common open-source tools on your own machine. Every page says what I ran, on what hardware, how long it took, and what broke on the way. Test box: 4 vCPU (capped at 1.5 CPU), 8 GB RAM, Ubuntu 24.04, no GPU, no Docker."
  echo ""
  echo "## Runbooks (tested on the box)"
  echo ""
  # One line per tested runbook: "- [name](link): one-line description. time."
  # TODO: parse the tested table out of README.md instead of hard-coding this list.
  grep '^| \[' README.md | grep -v 'not tested yet' | while IFS= read -r row; do
    cell=$(echo "$row" | awk -F'|' '{print $2}')
    name=$(echo "$cell" | sed -E 's/.*\[([^]]+)\].*/\1/')
    link=$(echo "$cell" | sed -E 's/.*\(([^)]+)\).*/\1/')
    what=$(echo "$row" | awk -F'|' '{gsub(/^ +| +$/,"",$3); print $3}')
    time=$(echo "$row" | awk -F'|' '{gsub(/^ +| +$/,"",$4); print $4}')
    echo "- [$name]($REPO/$link): $what $time."
  done
  echo ""
  echo "## Handbooks (from official docs, not tested yet)"
  echo ""
  grep '^| \[' README.md | grep 'not tested yet' | while IFS= read -r row; do
    cell=$(echo "$row" | awk -F'|' '{print $2}')
    name=$(echo "$cell" | sed -E 's/.*\[([^]]+)\].*/\1/')
    link=$(echo "$cell" | sed -E 's/.*\(([^)]+)\).*/\1/')
    what=$(echo "$row" | awk -F'|' '{gsub(/^ +| +$/,"",$3); print $3}')
    echo "- [$name]($REPO/$link): $what"
  done
  echo ""
  echo "## Reference"
  echo ""
  echo "- [Measured times]($REPO/TIMINGS.md)"
  echo "- [Problems I hit, and the fix for each]($REPO/TROUBLESHOOTING.md)"
  echo "- [Who this fits]($REPO/FIT.md)"
  echo "- [Paid setup details]($REPO/services.md)"
  echo ""
  echo "## Optional"
  echo ""
  echo "- Full text of every page in this repo: [llms-full.txt]($REPO/llms-full.txt)"
} > "$OUT"

echo "wrote $OUT (llms.txt untouched)"
echo "diff it before moving over: diff llms.txt $OUT"
