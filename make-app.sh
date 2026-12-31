#!/bin/sh
# Builds out/Bloodtrail.app and signs it for this Mac only.
set -eu
cd "$(dirname "$0")"
export PATH="$HOME/.blood/bin:$PATH"
blood build -o out/bloodtrail
app=out/Bloodtrail.app
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources/data"
cp packaging/Info.plist "$app/Contents/Info.plist"
# A new file, so a copy that is open keeps running on the old one.
rm -f "$app/Contents/MacOS/bloodtrail"
cp out/bloodtrail "$app/Contents/MacOS/bloodtrail"
cp packaging/icon/bloodtrail.icns "$app/Contents/Resources/"
cp data/*.json "$app/Contents/Resources/data/"
cp packaging/update.sh "$app/Contents/Resources/"
cp LICENSE THIRD_PARTY_NOTICES.txt "$app/Contents/Resources/"
codesign --force --sign - "$app"
echo "built $app"
