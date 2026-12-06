#!/usr/bin/env bash
# check-links.sh: HEAD-check every buy link and the public site.
# Run weekly. A non-200 line means someone should look at that link today.
# Needs curl only.
set -u

check() { # $1 = label, $2 = url
  code=$(curl -s -o /dev/null -w '%{http_code}' -L --max-time 30 "$2")
  echo "$code  $1  $2"
}

check "gumroad-local-ai"   "https://6hn68.gumroad.com/l/vheofb"
check "gumroad-gitea"      "https://6hn68.gumroad.com/l/ooydy"
check "gumroad-notes"      "https://6hn68.gumroad.com/l/zebwbu"
check "gumroad-all-three"  "https://6hn68.gumroad.com/l/jupych"
check "github-pages"       "https://6hn68.github.io/selfhost-runbooks/"
