# scripts/visual-env.sh: visual snapshot

# INFO: sourced by the visual scripts. points XDG dirs at one isolated root: `~/.cache/zitchdog-visual`
# INFO: so plugins, state and lazy-lock never touch the real config.

# shellcheck shell=bash

ZITCHDOG_VISUAL_ROOT="${ZITCHDOG_VISUAL_ROOT:-${XDG_CACHE_HOME:-$HOME/.cache}/zitchdog-visual}"
export ZITCHDOG_VISUAL_ROOT
export XDG_CONFIG_HOME="$ZITCHDOG_VISUAL_ROOT/config"
export XDG_DATA_HOME="$ZITCHDOG_VISUAL_ROOT/data"
export XDG_STATE_HOME="$ZITCHDOG_VISUAL_ROOT/state"
export XDG_CACHE_HOME="$ZITCHDOG_VISUAL_ROOT/cache"
