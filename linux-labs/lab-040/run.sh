#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
id; getent passwd "$(id -un)"; id -Gn
echo "Verification passed"
