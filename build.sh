#!/usr/bin/env bash

if ! command -v uv &> /dev/null; then
  echo "Failed to find uv installation. Please install uv: https://docs.astral.sh/uv/getting-started/installation"
fi

make build
