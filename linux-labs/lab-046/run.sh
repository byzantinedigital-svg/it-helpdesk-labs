#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
touch present; missing=0; for f in present absent; do if [[ -f "$f" ]]; then echo "$f OK"; else echo "$f MISSING"; ((missing+=1)); fi; done; test "$missing" = 1
echo "Verification passed"
