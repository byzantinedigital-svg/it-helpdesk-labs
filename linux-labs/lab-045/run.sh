#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
getent hosts localhost; cat /proc/net/route; test -r /proc/net/tcp
echo "Verification passed"
