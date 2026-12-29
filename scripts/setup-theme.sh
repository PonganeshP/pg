#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
if [[ -d themes/PaperMod/layouts ]]; then
  echo "PaperMod is already present."
  exit 0
fi
mkdir -p themes
temp="$(mktemp -d)"
trap 'rm -rf "$temp"' EXIT
git init -q "$temp/PaperMod"
git -C "$temp/PaperMod" fetch --depth 1 https://github.com/adityatelange/hugo-PaperMod.git 2ede2cdb9cdbfffdf2419a40d238bc80dd87c227
git -C "$temp/PaperMod" checkout --detach FETCH_HEAD
rm -rf "$temp/PaperMod/.git"
test -f "$temp/PaperMod/LICENSE"
mv "$temp/PaperMod" themes/PaperMod
