#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
touch private; chmod 600 private; test "$(stat -c %a private)" = 600; ls -l private
echo "Verification passed"
