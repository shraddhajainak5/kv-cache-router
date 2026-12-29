# KV-Cache-Aware LLM Router
![CI](https://github.com/shraddhajainak5/kv-cache-router/actions/workflows/ci.yml/badge.svg)

A Go router for multi-replica vLLM serving that sends each request to the replica
most likely to already hold its prompt prefix in KV cache, while balancing load.

## Status
In development

## Repository layout
- `router/` — Go router
- `loadgen/` — Python workload generator
- `bench/` — benchmark harness and results
- `notebooks/` — Kaggle GPU benchmark notebooks
- `scripts/` — local dev scripts
- `docs/` — design doc and notes