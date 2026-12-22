#!/bin/sh
# Builds the Godot Asset Store upload: upload/mapstack-lite-<version>.zip, whose root holds only
# addons/mapstack_lite/ (no outer folder, no .gitignore or .gitattributes), from the committed files alone, so a
# stray local file can never ship. Then checks the zip lists exactly the committed addon files.
# Run from anywhere: sh tools/store_zip.sh
set -eu
cd "$(dirname "$0")/.."
version=$(sed -n 's/^version="\(.*\)"$/\1/p' addons/mapstack_lite/plugin.cfg)
[ -n "$version" ] || { echo "store_zip: no version in addons/mapstack_lite/plugin.cfg" >&2; exit 1; }
if [ -n "$(git status --porcelain -- addons/mapstack_lite)" ]; then
  echo "store_zip: commit addons/mapstack_lite first; the zip is built from the last commit" >&2
  exit 1
fi
# The last commit that changed the addon: the same addon always gives the same zip bytes (git archive stamps the
# commit's id and time), so committing the zip itself or the docs does not change it.
source_commit=$(git log -1 --format=%H -- addons/mapstack_lite)
out="upload/mapstack-lite-$version.zip"
mkdir -p upload
rm -f "$out"
git archive --format=zip -o "$out" "$source_commit" addons/mapstack_lite
in_zip=$(unzip -Z1 "$out" | grep -v '/$' | sort)
committed=$(git ls-files addons/mapstack_lite | sort)
if [ "$in_zip" != "$committed" ]; then
  echo "store_zip: $out does not match the committed addon files" >&2
  exit 1
fi
outside=$(unzip -Z1 "$out" | grep -v '^addons/$' | grep -v '^addons/mapstack_lite/' || true)
if [ -n "$outside" ]; then
  echo "store_zip: $out holds files outside addons/mapstack_lite/: $outside" >&2
  exit 1
fi
echo "store_zip: $out ($(echo "$in_zip" | wc -l | tr -d ' ') files, all under addons/mapstack_lite/, from commit $source_commit)"
