#!/usr/bin/env bash
# Usage: ./scripts/run_replicas.sh [N]
# Starts N llama.cpp replicas on ports 8001..800N
set -euo pipefail
N=${1:-2}
mkdir -p logs
for i in $(seq 1 "$N"); do
  llama-server -hf Qwen/Qwen2.5-0.5B-Instruct-GGUF:Q4_K_M \
    --host 127.0.0.1 --port "800$i" --ctx-size 4096 \
    > "logs/replica-$i.log" 2>&1 &
  echo "replica $i -> http://localhost:800$i (log: logs/replica-$i.log)"
done
echo "Started $N replicas. Stop them with ./scripts/stop_replicas.sh"