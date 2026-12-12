#!/bin/sh

choice=$(printf '%s\n' Lock Logout Reboot Shutdown | rofi -dmenu -i -p System) || exit 0

case "$choice" in
    Lock) sh "$HOME/.config/sway/lock.sh" ;;
    Logout) swaymsg exit ;;
    Reboot) systemctl reboot ;;
    Shutdown) systemctl poweroff ;;
esac
