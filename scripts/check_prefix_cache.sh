#!/usr/bin/env bash
# Sends the same long prompt twice to one replica and compares prompt processing.
# Usage: ./scripts/check_prefix_cache.sh [port]
set -euo pipefail
PORT=${1:-8001}
PROMPT="$(printf 'You are a helpful assistant. %.0s' {1..200}) Say hi."
for run in 1 2; do
  curl -s "localhost:$PORT/completion" \
    -d "{\"prompt\": \"$PROMPT\", \"n_predict\": 8, \"cache_prompt\": true}" |
  uv run --no-project python -c "import sys,json; t=json.load(sys.stdin)['timings']; \
print(f'run $run: prompt tokens processed={t[\"prompt_n\"]}, prompt time={t[\"prompt_ms\"]:.0f} ms')"
done