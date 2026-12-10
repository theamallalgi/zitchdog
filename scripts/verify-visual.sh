#!/usr/bin/env bash

# scripts/verify-visual.sh: visual snapshot

# INFO: re-captures every tests/snapshots/*.snap and compares it with the committed file. prints MATCH or CHANGED per snapshot, exits 1 if any differ.
# INFO: needs `scripts/visual-setup.sh` run once on the machine.
# NOTE: not in CI or the pre-push hook. an intentional color change on screen makes snapshots CHANGED: re-capture with `scripts/snapshot.sh`.

set -euo pipefail

# shellcheck source=scripts/visual-capture.sh
source "$(dirname "$0")/visual-capture.sh"

# no colors when piped, redirected, or when NO_COLOR is set
if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  RED=$'\033[0;31m'
  GREEN=$'\033[0;32m'
  RESET=$'\033[0m'
else
  RED='' GREEN='' RESET=''
fi

fail=0
for baseline in tests/snapshots/*.snap; do
  name=$(basename "$baseline" .snap)

  # Snapshot names are <fixture>[.<trigger>]. A fixture file with that exact
  # name wins, otherwise the last suffix is the trigger.
  if [[ -f "tests/fixtures/$name" ]]; then
    fixture="tests/fixtures/$name"
    trigger=""
  else
    fixture="tests/fixtures/${name%.*}"
    trigger="${name##*.}"
  fi

  tmp=$(mktemp)
  if ! captureScreen "$fixture" "$trigger" "$tmp"; then
    echo "[${name}] ${RED}CAPTURE FAILED${RESET}"
    fail=1
  elif diff -q "$baseline" "$tmp" >/dev/null; then
    echo "[${name}] ${GREEN}MATCH${RESET}"
  else
    echo "[${name}] ${RED}CHANGED${RESET}"
    diff "$baseline" "$tmp" || true
    fail=1
  fi
  rm -f "$tmp"
done

exit $fail
