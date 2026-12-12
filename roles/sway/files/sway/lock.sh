#!/bin/sh

# Only blurred images are written to this private, short-lived directory.
umask 077
set -- -f -c 101112

if [ -n "${XDG_RUNTIME_DIR:-}" ] && command -v grim >/dev/null 2>&1 &&
    command -v magick >/dev/null 2>&1 && command -v jq >/dev/null 2>&1; then
    temp_dir=$(mktemp -d "$XDG_RUNTIME_DIR/swaylock.XXXXXXXX") || temp_dir=
    if [ -n "$temp_dir" ]; then
        trap 'rm -f "$temp_dir"/*.png "$temp_dir/outputs"; rmdir "$temp_dir"' EXIT
        swaymsg -t get_outputs -r | jq -r '.[] | select(.active) | .name' > "$temp_dir/outputs"
        count=0
        while IFS= read -r output; do
            [ -n "$output" ] || continue
            count=$((count + 1))
            image="$temp_dir/$count.png"
            if grim -o "$output" - | magick png:- -resize 12.5% -blur 0x3 \
                -resize 800% -fill black -colorize 35% "png:$image"; then
                set -- "$@" --image "$output:$image"
            else
                rm -f "$image"
            fi
        done < "$temp_dir/outputs"
    fi
fi

# -f returns only after swaylock has locked the session and loaded its images.
swaylock "$@"
