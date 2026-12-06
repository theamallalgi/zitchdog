#!/usr/bin/env bash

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
