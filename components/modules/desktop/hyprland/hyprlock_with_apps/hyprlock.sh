#! /usr/bin/env bash

window_rules='monitor = "eDP-1", float = true, decorate = false, border_size = 0, no_shadow = true, no_anim = true'
asciiquarium="alacritty -e asciiquarium -t"
cava="alacritty -o window.opacity=0 -e cava"
cmatrix="alacritty -o window.opacity=0 font.size=15 -e cmatrix -u 12 -C magenta"

pkill -USR1 waybar
hyprctl dispatch 'hl.dsp.focus({ monitor = "eDP-1" })'
# hyprctl dispatch 'hl.dsp.focus({ workspace = "name:hyprlock" })'
# hyprctl dispatch 'hl.dsp.workspace.toggle_special("hyprlock")'
hyprctl dispatch "hl.dsp.exec_cmd(\"$asciiquarium\", { $window_rules, size = \"monitor_w monitor_h\", move = \"0 0\" })"
sleep 0.1
hyprctl dispatch "hl.dsp.exec_cmd(\"$cava\", { $window_rules, size = \"1630 250\", move = \"0 monitor_h-230\", no_blur = true })"
# hyprctl dispatch "hl.dsp.exec_cmd(\"$cmatrix\", { $window_rules, size = \"monitor_w*0.2 monitor_h\", move = \"0 0\" })"
# sleep 0.5
# hyprctl dispatch "hl.dsp.exec_cmd(\"$cmatrix\", { $window_rules, size = \"monitor_w*0.2 monitor_h\", move = \"monitor_w*0.8 0\" })"
hyprlock --immediate
pkill -f "$asciiquarium"
pkill -f "$cava"
# pkill -f "$cmatrix"
# hyprctl dispatch 'hl.dsp.focus({ workspace = "previous" })'
pkill -USR1 waybar
