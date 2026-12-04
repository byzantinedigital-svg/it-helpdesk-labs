#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir source restored; echo important > source/file; tar -czf backup.tar.gz source; tar -xzf backup.tar.gz -C restored; cmp source/file restored/source/file; sha256sum source/file restored/source/file
echo "Verification passed"
