#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir app; echo setting=enabled > app/config; chmod 000 app/config; mv app/config app/config.bak; test ! -e app/config; mv app/config.bak app/config; chmod 640 app/config; test "$(stat -c %a app/config)" = 640; grep -qx setting=enabled app/config
echo "Verification passed"
