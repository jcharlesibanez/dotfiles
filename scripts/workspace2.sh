#!/usr/bin/env bash
# Media workspace (master layout via workspace rule in hyprland.lua):
#
#   +-----------------+-----------------+
#   |                 |     bluetui     |
#   |  YouTube Music  +-----------------+
#   |                 |      cava       |
#   +-----------------+-----------------+
#
# Usage: workspace2.sh [workspace]   (default 2)
# Everything is opened silently onto the workspace, so it never takes focus and can run
# behind the lock screen. YouTube Music opens first (it becomes the master on the left);
# bluetui and cava then join the right-hand stack in that order.

ws="${1:-2}"

log="${XDG_RUNTIME_DIR:-/tmp}/workspace2.log"
exec >"$log" 2>&1
set -x

# Is a window of class $1 on $ws?
on_ws() {
  hyprctl clients | awk -v c="$1" -v w="$ws" '
    /^\tworkspace: / { cur = $2 }
    /^\tclass: /     { if ($2 == c && cur == w) found = 1 }
    END { exit !found }'
}

# Open $2 silently on $ws (unless a $1 window is already there) and wait up to $3 tenths of a second.
open_silent() {
  local class="$1" cmd="$2" tries="$3"
  on_ws "$class" && return 0
  hyprctl dispatch "hl.dsp.exec_cmd(\"$cmd\", { workspace = \"$ws silent\" })" >/dev/null
  for _ in $(seq "$tries"); do
    on_ws "$class" && return 0
    sleep 0.1
  done
  return 1
}

cd "$HOME" || exit 1
open_silent dash-youtube-music "brave --app=https://music.youtube.com --class=dash-youtube-music" 300
open_silent dash-bluetui "kitty --class dash-bluetui -e bluetui" 50
open_silent dash-cava    "kitty --class dash-cava -e cava"       50
