#!/usr/bin/env bash

# scripts/verify-noop.sh: comparison script

# INFO: makes a git worktree of main at ../zitchdog-verify, dumps both variants from there and from your tree, and diffs them.
# INFO: IDENTICAL means nothing changed, which is required for a pure refactor.
# INFO: DIFFERS prints the diff, red for removed and green for added, and is only acceptable if every line was intended.
# INFO: FAILED TO GENERATE OUTPUT means a dump came back empty.
# NOTE: I usually run it alone, in case of crashes, run: git worktree remove --force ../zitchdog-verify; git worktree prune

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

BASE_BRANCH="${1:-main}"
VARIANTS=("grape" "pine")
WORKTREE_DIR="../zitchdog-verify"
TMP_DIR=$(mktemp -d)

# no colors when piped, redirected, or when NO_COLOR is set
if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  RED=$'\033[0;31m'
  GREEN=$'\033[0;32m'
  YELLOW=$'\033[0;33m'
  BOLD=$'\033[1m'
  RESET=$'\033[0m'
else
  RED='' GREEN='' YELLOW='' BOLD='' RESET=''
fi

say() {
  printf '%s\n' "$*"
}

# indent every line of a file by two spaces, skipping missing or empty files
indent() {
  [[ -s "$1" ]] && sed 's/^/  /' "$1"
  return 0
}

# shellcheck disable=SC2329
cleanup() {
  git worktree remove --force "$WORKTREE_DIR" 2>/dev/null || true
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

say "${BOLD}Setting up worktree for '$BASE_BRANCH'...${RESET}"

# a crashed earlier run can leave a stale worktree behind
git worktree remove --force "$WORKTREE_DIR" 2>/dev/null || true
git worktree prune

if ! git worktree add --force "$WORKTREE_DIR" "$BASE_BRANCH" >/dev/null 2>"$TMP_DIR/git.err"; then
  say "${RED}${BOLD}COULD NOT CREATE WORKTREE${RESET}"
  indent "$TMP_DIR/git.err"
  exit 1
fi
say "------"

mkdir -p "$WORKTREE_DIR/scripts"
cp scripts/minimal_init.lua "$WORKTREE_DIR/scripts/minimal_init.lua"
cp scripts/dump_groups.lua "$WORKTREE_DIR/scripts/dump_groups.lua"

fail=0

for variant in "${VARIANTS[@]}"; do
  current_out="$TMP_DIR/current_${variant}.txt"
  current_err="$TMP_DIR/current_${variant}.err"
  base_out="$TMP_DIR/base_${variant}.txt"
  base_err="$TMP_DIR/base_${variant}.err"

  nvim --headless --clean -u scripts/minimal_init.lua \
    -c "lua dofile(vim.fn.getcwd() .. '/scripts/dump_groups.lua')('$variant', '$current_out')" \
    -c "qa" 2>"$current_err" || true

  (cd "$WORKTREE_DIR" && nvim --headless --clean -u scripts/minimal_init.lua \
    -c "lua dofile(vim.fn.getcwd() .. '/scripts/dump_groups.lua')('$variant', '$base_out')" \
    -c "qa" 2>"$base_err") || true

  if [[ ! -s "$current_out" || ! -s "$base_out" ]]; then
    say "[${variant}] ${YELLOW}${BOLD}FAILED TO GENERATE OUTPUT${RESET}"
    if [[ ! -s "$current_out" ]]; then
      say "  current tree: no output"
      indent "$current_err"
    fi
    if [[ ! -s "$base_out" ]]; then
      say "  '$BASE_BRANCH': no output"
      indent "$base_err"
    fi
    fail=1
    continue
  fi

  diff_rc=0
  diff_out=$(diff "$base_out" "$current_out") || diff_rc=$?

  if [[ $diff_rc -eq 0 ]]; then
    say "[${variant}] ${GREEN}${BOLD}IDENTICAL${RESET}"
  elif [[ $diff_rc -eq 1 ]]; then
    say "[${variant}] ${RED}${BOLD}DIFFERS${RESET}"
    # only the changed lines: "<" is the base branch, ">" is the current tree
    while IFS= read -r line; do
      case "$line" in
      "<"*) say "  ${RED}${line}${RESET}" ;;
      ">"*) say "  ${GREEN}${line}${RESET}" ;;
      esac
    done <<<"$diff_out"
    fail=1
  else
    say "[${variant}] ${YELLOW}${BOLD}DIFF FAILED${RESET}"
    fail=1
  fi
done

say "------"
if [[ $fail -eq 0 ]]; then
  say "${GREEN}${BOLD}ALL VARIANTS PASSED${RESET}"
else
  say "${RED}${BOLD}ONE OR MORE VARIANTS FAILED${RESET}"
fi

exit $fail
