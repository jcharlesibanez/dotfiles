#!/usr/bin/env bash
# Builds the startup layout on the current workspace (dwindle):
#
#   +-----------------+-----------------+
#   |    terminal     |  pipes.sh -p 4  |
#   +--------+--------+-----------------+
#   |peaclock|cmatrix |      btop       |
#   +--------+--------+-----------------+

disp() { hyprctl dispatch "$1" >/dev/null; }

# Launch a command and wait (max ~5s) until a window with the given class maps.
launch() {
  local class="$1"; shift
  "$@" >/dev/null 2>&1 &
  for _ in $(seq 50); do
    hyprctl clients | grep -q "class: ${class}$" && { sleep 0.15; return; }
    sleep 0.1
  done
}

launch kitty         kitty
disp 'hl.dsp.layout("preselect r")'
launch dash-pipes    kitty --class dash-pipes -e pipes.sh -p 4 -t 1
disp 'hl.dsp.layout("preselect d")'
launch dash-btop     kitty --class dash-btop -e btop
disp 'hl.dsp.focus({ direction = "left" })'
disp 'hl.dsp.layout("preselect d")'
launch dash-peaclock kitty --class dash-peaclock -e peaclock
disp 'hl.dsp.layout("preselect r")'
launch dash-cmatrix  kitty --class dash-cmatrix -e cmatrix -C red
disp 'hl.dsp.focus({ direction = "up" })'
