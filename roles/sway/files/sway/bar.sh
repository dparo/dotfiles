#!/bin/sh

if pgrep -u "$(id -u)" -x waybar >/dev/null; then
    pkill -USR2 -u "$(id -u)" -x waybar
else
    exec waybar -c "$HOME/.config/waybar-sway/config.jsonc" -s "$HOME/.config/waybar-sway/style.css"
fi


