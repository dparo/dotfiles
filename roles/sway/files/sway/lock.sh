#!/bin/sh

# Only blurred images are written to this private, short-lived directory.
umask 077
set -- -f -c 101112

# Text is captured once so every monitor shows the same information.
system_info="$(hostname)  ·  $(date '+%A, %d %B %Y')"
# ImageMagick interprets percent escapes in annotations.
system_info=$(printf '%s' "$system_info" | sed 's/%/%%/g')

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
                -resize 800% -fill black -colorize 35% \
                \( +clone -alpha transparent -gravity south -fill '#000000e0' \
                   -font 'Noto-Sans-Bold' -pointsize 68 -kerning 7 \
                   -annotate +0+133 'LOCKED' \
                   -font 'Noto-Sans-Regular' -kerning 0 -pointsize 23 \
                   -annotate +0+88 "$system_info" \
                   -blur 0x3 \) -compose over -composite \
                -gravity south -fill '#f5f5f5' -stroke none \
                -font 'Noto-Sans-Bold' -pointsize 68 -kerning 7 \
                -annotate +0+135 'LOCKED' \
                -font 'Noto-Sans-Regular' -kerning 0 -pointsize 23 \
                -annotate +0+90 "$system_info" \
                "png:$image"; then
                set -- "$@" --image "$output:$image"
            else
                rm -f "$image"
            fi
        done < "$temp_dir/outputs"
    fi
fi

# -f returns only after swaylock has locked the session and loaded its images.
swaylock "$@"
