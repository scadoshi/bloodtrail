#!/bin/sh
# Builds out/Bloodtrail.dmg, for Apple silicon and Intel Macs. The app is signed ad hoc, not notarized.
set -eu
cd "$(dirname "$0")/.."
export PATH="$HOME/.blood/bin:$PATH"
# Not under this folder: Blood reads everything in it, and won't take the link to /Applications.
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
mkdir -p out "$out/disk"
blood build -o "$out/arm64"
blood build --target x86_64-apple-macosx15.0 -o "$out/x86_64"
app="$out/disk/Bloodtrail.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources/data"
lipo -create "$out/arm64" "$out/x86_64" -output "$app/Contents/MacOS/bloodtrail"
cp packaging/Info.plist "$app/Contents/Info.plist"
cp packaging/icon/bloodtrail.icns LICENSE THIRD_PARTY_NOTICES.txt "$app/Contents/Resources/"
cp data/*.json "$app/Contents/Resources/data/"
cp packaging/update.sh "$app/Contents/Resources/"
codesign --force --sign - "$app"
# Dragging one onto the other installs it.
ln -s /Applications "$out/disk/Applications"
hdiutil create -quiet -ov -volname Bloodtrail -srcfolder "$out/disk" -fs HFS+ -format UDZO out/Bloodtrail.dmg
echo "built out/Bloodtrail.dmg"
