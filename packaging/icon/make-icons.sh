#!/bin/sh
# Makes bloodtrail.icns and bloodtrail.ico from the three drawings beside it.
# The small one has heavier lines and no glow, for 32 to 48 pixels.
# The tiny one is only the B and the red triangle, for 24 and under. Windows gets it at 32 too,
# because the taskbar shrinks that size.
# Needs rsvg-convert (librsvg) and magick (ImageMagick).
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

set_dir="$tmp/bloodtrail.iconset"
mkdir "$set_dir"
mac() { rsvg-convert -w "$2" -h "$2" "$1" -o "$set_dir/icon_$3.png"; }
mac bloodtrail-tiny.svg 16 16x16
mac bloodtrail-small.svg 32 16x16@2x
mac bloodtrail-small.svg 32 32x32
mac bloodtrail.svg 64 32x32@2x
mac bloodtrail.svg 128 128x128
mac bloodtrail.svg 256 128x128@2x
mac bloodtrail.svg 256 256x256
mac bloodtrail.svg 512 256x256@2x
mac bloodtrail.svg 512 512x512
mac bloodtrail.svg 1024 512x512@2x
iconutil -c icns "$set_dir" -o bloodtrail.icns

# Windows icons run edge to edge, so trim the margin a Mac icon keeps.
for f in bloodtrail bloodtrail-small bloodtrail-tiny; do
    sed 's/viewBox="0 0 1024 1024"/viewBox="96 96 832 832"/' "$f.svg" > "$tmp/$f.svg"
done
for n in 16 20 24 32; do rsvg-convert -w $n -h $n "$tmp/bloodtrail-tiny.svg" -o "$tmp/$n.png"; done
for n in 40 48; do rsvg-convert -w $n -h $n "$tmp/bloodtrail-small.svg" -o "$tmp/$n.png"; done
for n in 64 128 256; do rsvg-convert -w $n -h $n "$tmp/bloodtrail.svg" -o "$tmp/$n.png"; done
cd "$tmp"
magick 16.png 20.png 24.png 32.png 40.png 48.png 64.png 128.png 256.png bloodtrail.ico
cd - > /dev/null
cp "$tmp/bloodtrail.ico" .
