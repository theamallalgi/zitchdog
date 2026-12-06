# shellcheck shell=bash
# scripts/visual-capture.sh
# Sourced by snapshot.sh and verify-visual.sh. Provides captureScreen.

cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit
# shellcheck source=scripts/visual-env.sh
source scripts/visual-env.sh

# captureScreen <fixture> <trigger> <outFile>
#
# Runs nvim in a private tmux server: its own socket and no user config, so the
# exported XDG variables reach nvim (a running server would not pass them on)
# and the result does not depend on ~/.tmux.conf. Polls until the screen is
# non-blank and unchanged for 10 polls (1 s), then writes the escape-coded
# capture. Fails if nvim exits early or nothing settles within 10 s.
captureScreen() {
  local fixture="$1" trigger="$2" out="$3"
  local sock="zitchdog-$$" sockPath cmd cur last="" stable=0 polls=0

  printf -v cmd 'ZITCHDOG_TRIGGER=%q nvim --clean -u scripts/visual_init.lua %q' "$trigger" "$fixture"
  tmux -L "$sock" -f /dev/null new-session -d -s snap -x 120 -y 40 "$cmd"
  sockPath=$(tmux -L "$sock" display-message -p '#{socket_path}')

  while ((stable < 10)); do
    if ! cur=$(tmux -L "$sock" capture-pane -t snap -p 2>/dev/null); then
      echo "captureScreen: nvim exited before the screen settled ($fixture), run scripts/visual-setup.sh" >&2
      rm -f "$sockPath"
      return 1
    fi
    if [[ -n "${cur//[[:space:]]/}" && "$cur" == "$last" ]]; then
      stable=$((stable + 1))
    else
      stable=0
    fi
    last="$cur"
    polls=$((polls + 1))
    if ((polls > 100)); then
      echo "captureScreen: screen did not settle within 10 s ($fixture)" >&2
      tmux -L "$sock" kill-server 2>/dev/null || true
      rm -f "$sockPath"
      return 1
    fi
    sleep 0.1
  done

  tmux -L "$sock" capture-pane -t snap -e -p >"$out"
  tmux -L "$sock" kill-server
  rm -f "$sockPath"
}
