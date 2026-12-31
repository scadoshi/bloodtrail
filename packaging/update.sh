#!/bin/sh
# Puts a downloaded Bloodtrail in place of the running one, then opens it.
# mac.sh PID DISK_IMAGE APP. Whatever goes wrong, the old app is left as it was and opens again.
pid=$1 image=$2 app=$3
i=0
while kill -0 "$pid" 2>/dev/null && [ $i -lt 100 ]; do sleep 0.2; i=$((i + 1)); done
mount=$(mktemp -d) new="$app.new" old="$app.old"
swap() {
    hdiutil attach -quiet -nobrowse -readonly -mountpoint "$mount" "$image" || return 1
    [ ! -e "$new" ] && [ ! -e "$old" ] || return 1
    ditto "$mount/Bloodtrail.app" "$new" || return 1
    codesign --verify --deep --strict "$new" || return 1
    [ "$(plutil -extract CFBundleIdentifier raw "$new/Contents/Info.plist")" = "$(plutil -extract CFBundleIdentifier raw "$app/Contents/Info.plist")" ] || return 1
    mv "$app" "$old" || return 1
    mv "$new" "$app" || { mv "$old" "$app"; return 1; }
    rm -rf "$old"
}
swap || { [ -e "$app" ] && rm -rf "$new"; }
hdiutil detach -quiet "$mount"
rmdir "$mount"
open "$app"
