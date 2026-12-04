#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
printf "accepted alice\nfailed bob\nfailed bob\nfailed carol\n" > auth.sample; grep "^failed" auth.sample | awk '{print $2}' | sort | uniq -c; test "$(grep -c "^failed" auth.sample)" = 3
echo "Verification passed"
