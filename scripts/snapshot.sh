#!/usr/bin/env bash

# scripts/snapshot.sh: visual snapshot

# INFO: writes new baseline.
# INFO: e.g., `./scripts/snapshot.sh tests/fixtures/sample.md noice` creates `sample.md.noice.snap`
# NOTE: verify-visual.sh re-captures every snapshot and prints MATCH, CHANGED with a diff, or CAPTURE FAILED

set -euo pipefail

# shellcheck source=scripts/visual-capture.sh
source "$(dirname "$0")/visual-capture.sh"

FIXTURE="$1"
TRIGGER="${2:-}"
NAME=$(basename "$FIXTURE")
if [[ -n "$TRIGGER" ]]; then
  NAME="${NAME}.${TRIGGER}"
fi

OUT_DIR="tests/snapshots"
mkdir -p "$OUT_DIR"

captureScreen "$FIXTURE" "$TRIGGER" "$OUT_DIR/${NAME}.snap"

echo "Captured: $OUT_DIR/${NAME}.snap"
