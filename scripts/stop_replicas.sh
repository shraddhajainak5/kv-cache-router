#!/usr/bin/env bash
# Stops all running llama.cpp replicas (Windows / Git Bash)
taskkill //IM llama-server.exe //F > /dev/null 2>&1 \
  && echo "stopped all replicas" || echo "no replicas running"