#!/bin/sh

# The portal runs "start" for screencasts and "stop" after all have ended.
# Serialize hooks to preserve the original Dunst pause level across overlaps.
[ -n "${XDG_RUNTIME_DIR:-}" ] || exit 1
umask 077
state="$XDG_RUNTIME_DIR/sway-screencast-dunst-pause"
exec 9>"$XDG_RUNTIME_DIR/sway-screencast-notifications.lock"
flock -x 9 || exit 1

case "$1" in
    start)
        if pgrep -u "$(id -u)" -x swaync >/dev/null; then
            swaync-client --skip-wait --inhibitor-add screencast >/dev/null 2>&1 || :
        fi
        if pgrep -u "$(id -u)" -x dunst >/dev/null; then
            if [ ! -f "$state" ]; then
                level=$(dunstctl get-pause-level 2>/dev/null)
                case "$level" in
                    ''|*[!0-9]*) exit 1 ;;
                esac
                printf '%s\n' "$level" > "$state" || exit 1
            fi
            dunstctl set-pause-level 100
        fi
        ;;
    stop)
        if pgrep -u "$(id -u)" -x swaync >/dev/null; then
            swaync-client --skip-wait --inhibitor-remove screencast >/dev/null 2>&1 || :
        fi
        if [ -f "$state" ]; then
            if pgrep -u "$(id -u)" -x dunst >/dev/null; then
                current=$(dunstctl get-pause-level 2>/dev/null)
                previous=$(cat "$state")
                # Do not overwrite a pause level changed during the share.
                if [ "$current" = 100 ]; then
                    case "$previous" in
                        ''|*[!0-9]*) exit 1 ;;
                        *) dunstctl set-pause-level "$previous" || exit 1 ;;
                    esac
                fi
            fi
            rm -f "$state"
        fi
        ;;
    *) exit 2 ;;
esac
