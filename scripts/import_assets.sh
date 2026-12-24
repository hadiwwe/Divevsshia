#!/usr/bin/env bash
set -euo pipefail

# Run this script from a machine that has assets.zip and Git LFS installed.
# Usage: ./scripts/import_assets.sh /path/to/assets.zip

ARCHIVE="${1:-assets.zip}"
REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"

if [[ ! -f "$ARCHIVE" ]]; then
  echo "Archive not found: $ARCHIVE" >&2
  exit 1
fi

if ! command -v git-lfs >/dev/null 2>&1; then
  echo "Git LFS is required. Install Git LFS, then rerun this script." >&2
  exit 1
fi

git lfs install
git lfs track "*.png" "*.jpg" "*.jpeg" "*.pkm" "*.dat"
mkdir -p assets
unzip -o "$ARCHIVE" -d .

# Verify expected source count before committing.
COUNT="$(find assets -type f | wc -l | tr -d ' ')"
if [[ "$COUNT" != "1150" ]]; then
  echo "Expected 1150 files under assets/, found $COUNT. Stop and inspect archive layout." >&2
  exit 1
fi

git add .gitattributes assets
git commit -m "Import original game assets via Git LFS"
git push origin main

echo "Imported $COUNT files. Verify LFS objects with: git lfs ls-files"
