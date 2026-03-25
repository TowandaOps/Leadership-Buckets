#!/bin/zsh

cd "/Users/j_brinn/Documents/Summer Buckets" || exit 1

PORT=8010
URL="http://localhost:${PORT}/index.html"

if lsof -iTCP:${PORT} -sTCP:LISTEN >/dev/null 2>&1; then
  open "${URL}"
  exit 0
fi

open "${URL}"
python3 -m http.server "${PORT}"
