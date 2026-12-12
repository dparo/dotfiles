#!/usr/bin/env bash

exec waybar -c "$HOME/.config/waybar-sway/config.jsonc" -s "$HOME/.config/waybar-sway/style.css"
exec_always sh -c 'pkill -USR2 -u "$(id -u)" -x waybar'
