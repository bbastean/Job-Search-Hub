#!/bin/sh
# Copies the shared rules into every skill, copies LICENSE and NOTICE into the
# plugin folder, and builds the zip people install.
# Run from the repo root:  sh tools/build.sh
set -e
cd "$(dirname "$0")/.."
for d in plugin/skills/*/; do
  mkdir -p "$d/references"
  cp plugin/shared/hub-rules.md "$d/references/hub-rules.md"
done
cp LICENSE plugin/LICENSE
cp NOTICE plugin/NOTICE
mkdir -p dist
rm -f dist/job-search-hub.zip
(cd plugin && zip -r -q ../dist/job-search-hub.zip . -x "*.DS_Store")
echo "Built dist/job-search-hub.zip"
