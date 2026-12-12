#!/bin/sh

# Cache deterministic patterns so reloads never need to regenerate them.
cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/sway/wallpapers"
choice=${1:-grid}
case "$choice" in
    grid|diagonal|gradient|triangles) ;;
    *) printf 'Unknown wallpaper: %s\n' "$choice" >&2; exit 1 ;;
esac

if command -v magick >/dev/null 2>&1; then
    image_tool=magick
elif command -v convert >/dev/null 2>&1; then
    image_tool=convert
else
    printf 'ImageMagick not found; using solid background.\n' >&2
    exit 0
fi

mkdir -p "$cache_dir" || exit 1
temp_dir=$(mktemp -d "$cache_dir/.generate.XXXXXXXX") || exit 1
trap 'rm -f "$temp_dir/tile.png" "$temp_dir/output.png"; rmdir "$temp_dir"' EXIT HUP INT TERM

if [ ! -s "$cache_dir/grid.png" ]; then
    if "$image_tool" -size 96x96 xc:'#101112' -stroke '#1c1e20' \
        -strokewidth 1 -draw 'line 0,0 95,0 line 0,0 0,95' "$temp_dir/tile.png" &&
        "$image_tool" -size 1920x1080 "tile:$temp_dir/tile.png" "$temp_dir/output.png"; then
        mv "$temp_dir/output.png" "$cache_dir/grid.png"
    fi
fi

if [ ! -s "$cache_dir/diagonal.png" ]; then
    if "$image_tool" -size 64x64 xc:'#101112' -stroke '#202225' \
        -strokewidth 1 -draw 'line -64,0 0,64 line 0,0 64,64 line 64,0 128,64' "$temp_dir/tile.png" &&
        "$image_tool" -size 1920x1080 "tile:$temp_dir/tile.png" "$temp_dir/output.png"; then
        mv "$temp_dir/output.png" "$cache_dir/diagonal.png"
    fi
fi

if [ ! -s "$cache_dir/gradient.png" ]; then
    if "$image_tool" -size 1920x1080 'gradient:#0c0d0e-#1b1d1f' \
        -seed 42 -attenuate 0.015 +noise Gaussian "$temp_dir/output.png"; then
        mv "$temp_dir/output.png" "$cache_dir/gradient.png"
    fi
fi

if [ ! -s "$cache_dir/triangles.png" ]; then
    if "$image_tool" -size 96x112 xc:'#101112' -stroke '#1c1e20' \
        -strokewidth 1 -draw 'line 0,0 96,0 line 0,56 96,56 line 0,0 96,112 line -96,0 0,112 line 96,0 0,112 line 192,0 96,112' "$temp_dir/tile.png" &&
        "$image_tool" -size 1920x1080 "tile:$temp_dir/tile.png" "$temp_dir/output.png"; then
        mv "$temp_dir/output.png" "$cache_dir/triangles.png"
    fi
fi

if [ -s "$cache_dir/$choice.png" ]; then
    swaymsg output '*' bg "$cache_dir/$choice.png" fill >/dev/null
else
    printf 'Could not generate %s wallpaper; using solid background.\n' "$choice" >&2
fi
