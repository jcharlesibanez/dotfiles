#!/usr/bin/env bash
# Terminal dashboard (lua:dashboard layout via workspace rule in hyprland.lua):
#
#   +-----------------+-----------------+
#   |    terminal     |  pipes.sh -p 4  |
#   +--------+--------+-----------------+
#   |peaclock|cmatrix |      btop       |
#   +--------+--------+-----------------+
#
# Usage: dashboard.sh [workspace]   (default 1)
# The layout places windows by class, so everything is opened silently at once, in any
# order, without focus — it can run behind the lock screen. The plain `kitty` window
# (class kitty) is your terminal; the dash-* classes are the fixed panels.

ws="${1:-1}"

open_silent() {
  hyprctl dispatch "hl.dsp.exec_cmd(\"$1\", { workspace = \"$ws silent\" })" >/dev/null
}

cd "$HOME" || exit 1
open_silent "kitty"
open_silent "kitty --class dash-peaclock -e peaclock"
open_silent "kitty --class dash-cmatrix -e cmatrix -C red"
open_silent "kitty --class dash-pipes -e pipes.sh -p 4 -t 1"
open_silent "kitty --class dash-btop -e btop"
