#!/bin/sh
# Installs the store zip the way a new user does and checks MapStack Free arrives and turns on:
# a fresh, empty Godot project, upload/mapstack-lite-<version>.zip unzipped into it, Lite turned on, and a driver
# plugin (tests/install_check/lite_check) that presses the dock's Install button and the license OK. The editor runs
# headless, so nothing opens on screen. Downloads the real MapStack Free zip from links.json (about 600 MB).
#   sh tools/install_check.sh [path to a Godot 4.7+ editor binary]
# Exit 0 and `install_check: pass ...` when MapStack Free is on and the log has no script errors.
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
godot=${1:-${GODOT:-/Applications/Godot.app/Contents/MacOS/Godot}}
version=$(sed -n 's/^version="\(.*\)"$/\1/p' "$here/addons/mapstack_lite/plugin.cfg")
zip="$here/upload/mapstack-lite-$version.zip"
[ -f "$zip" ] || sh "$here/tools/store_zip.sh"
work=$(mktemp -d /tmp/mapstack-lite-check.XXXXXX)
name="mapstack-lite-check-$(basename "$work")"
proj="$work/project"
mkdir -p "$proj"
unzip -q "$zip" -d "$proj"
cp -R "$here/tests/install_check/lite_check" "$proj/addons/lite_check"
cat > "$proj/project.godot" <<EOF
config_version=5

[application]

config/name="$name"

[editor_plugins]

enabled=PackedStringArray("res://addons/mapstack_lite/plugin.cfg", "res://addons/lite_check/plugin.cfg")
EOF
log="$work/editor.log"
echo "install_check: $("$godot" --version) in $proj"
"$godot" --headless --editor --path "$proj" > "$log" 2>&1 || true
grep "LITE_CHECK" "$log" || true
user_data="$HOME/Library/Application Support/Godot/app_userdata/$name"
rm -rf "$user_data"
# Shader (.glsl) import errors appear in every headless run: no GPU to compile them, not a fault of the addon.
errors=$(grep -E "SCRIPT ERROR|Parse Error|Compile Error|Failed to load script" "$log" | grep -v '\.glsl' || true)
files=$(find "$proj/addons/mapstack" -type f ! -name '*.import' 2>/dev/null | wc -l | tr -d ' ')
if grep -q "LITE_CHECK pass" "$log" && [ -z "$errors" ]; then
  echo "install_check: pass, $files files in addons/mapstack, no script errors"
  rm -rf "$work"
  exit 0
fi
[ -n "$errors" ] && echo "$errors" | head -20
echo "install_check: FAIL, log kept at $log"
exit 1
