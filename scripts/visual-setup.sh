#!/usr/bin/env bash

# scripts/visual-setup.sh: visual snapshot

# INFO: clones lazy.nvim, pins it and installs the plugins from tests/lazy-lock.json
# INFO: the plugins the visual snapshots need ( into the isolated root )
# INFO: idempotent. run once per machine, and again after tests/lazy-lock.json changes.

set -euo pipefail

cd "$(dirname "$0")/.."
# shellcheck source=scripts/visual-env.sh
source scripts/visual-env.sh

lazyPath="$XDG_DATA_HOME/nvim/lazy/lazy.nvim"
lockfile="tests/lazy-lock.json"
log="$ZITCHDOG_VISUAL_ROOT/setup.log"

mkdir -p "$ZITCHDOG_VISUAL_ROOT"

if [[ ! -d "$lazyPath" ]]; then
  git clone --quiet --filter=blob:none \
    https://github.com/folke/lazy.nvim.git "$lazyPath"
fi

if [[ -f "$lockfile" ]]; then
  # lazy.nvim bootstraps itself and restore does not move it, so pin it here.
  lazyCommit=$(sed -n 's/.*"lazy\.nvim".*"commit": "\([0-9a-f]*\)".*/\1/p' "$lockfile")
  if [[ -n "$lazyCommit" ]]; then
    git -C "$lazyPath" -c advice.detachedHead=false checkout --quiet "$lazyCommit"
  fi
  cmds=("+Lazy! install" "+Lazy! restore")
else
  cmds=("+Lazy! sync")
fi

if ! nvim --headless --clean -u scripts/visual_init.lua "${cmds[@]}" +qa >"$log" 2>&1; then
  tail -n 30 "$log" >&2
  echo "visual-setup failed, full log: $log" >&2
  exit 1
fi

echo "Visual plugins ready in $ZITCHDOG_VISUAL_ROOT"
