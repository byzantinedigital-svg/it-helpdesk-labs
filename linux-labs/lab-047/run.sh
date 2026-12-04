#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir data; dd if=/dev/zero of=data/sample bs=1024 count=16 status=none; df -h .; du -sh data; test "$(stat -c %s data/sample)" = 16384
echo "Verification passed"
