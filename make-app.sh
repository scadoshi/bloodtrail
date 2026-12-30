#!/bin/sh
# Builds out/Waystone.app and signs it for this Mac only.
set -eu
cd "$(dirname "$0")"
export PATH="$HOME/.blood/bin:$PATH"
blood build -o out/waystone
app=out/Waystone.app
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources/data"
cp packaging/Info.plist "$app/Contents/Info.plist"
cp out/waystone "$app/Contents/MacOS/waystone"
cp data/*.json "$app/Contents/Resources/data/"
cp LICENSE THIRD_PARTY_NOTICES.txt "$app/Contents/Resources/"
codesign --force --sign - "$app"
echo "built $app"
