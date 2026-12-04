#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
sleep 60 & p=$!; trap 'kill "$p" 2>/dev/null || true' EXIT; ps -p "$p"; kill "$p"; wait "$p" || true; free -m
echo "Verification passed"
