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
# macOS gives apps built with an older kit, like the one on GitHub's machines, its old flat window
# buttons. Say it was built with the current one. A signature from the linker would get in the way.
for half in arm64 x86_64; do
    codesign --remove-signature "$out/$half" 2>/dev/null || true
    vtool -set-build-version macos 15.0 27.2 -replace -output "$out/$half.new" "$out/$half"
done
lipo -create "$out/arm64.new" "$out/x86_64.new" -output "$app/Contents/MacOS/bloodtrail"
cp packaging/Info.plist "$app/Contents/Info.plist"
cp packaging/icon/bloodtrail.icns LICENSE THIRD_PARTY_NOTICES.txt "$app/Contents/Resources/"
cp data/*.json "$app/Contents/Resources/data/"
cp packaging/update.sh "$app/Contents/Resources/"
chmod 755 "$app/Contents/MacOS/bloodtrail"
codesign --force --sign - "$app"
# Dragging one onto the other installs it.
ln -s /Applications "$out/disk/Applications"
hdiutil create -quiet -ov -volname Bloodtrail -srcfolder "$out/disk" -fs HFS+ -format UDZO out/Bloodtrail.dmg
echo "built out/Bloodtrail.dmg"
