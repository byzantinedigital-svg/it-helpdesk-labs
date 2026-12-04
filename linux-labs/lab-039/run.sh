#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir -p data; printf "hello\n" > data/file; ln -s data/file link; test "$(cat link)" = hello
echo "Verification passed"
