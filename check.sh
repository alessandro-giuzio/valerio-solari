#!/usr/bin/env bash
set -e
npx astro check
npx prettier --check .
# Build quietly: show the log only when the build fails.
log="$(mktemp)"
if ! npm run build >"$log" 2>&1; then tail -n 60 "$log"; rm -f "$log"; exit 1; fi
rm -f "$log"
echo "GATE: PASS"
