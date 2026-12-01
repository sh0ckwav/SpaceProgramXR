#!/usr/bin/env bash
# Fetches PICO's SpatialAdapter package from the official PICO-Unity-SDK repo at a
# pinned commit and applies this project's Unity 6.6 compatibility patch.
#
# The package is PICO proprietary code and is NOT committed to this repo
# (Packages/com.bytedance.pico.spatialadapter/ is gitignored). Run this once after
# cloning, before opening the project in Unity.
#
# Usage: Patches/setup-spatialadapter.sh [--force]
set -euo pipefail

SDK_REPO="https://github.com/Pico-Developer/PICO-Unity-SDK.git"
SDK_COMMIT="673b0f84355585c45aaf0ba477d48f480472e51d" # PICO Unity SDK 6.2.0 (main, 2026-11-10)

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/Packages/com.bytedance.pico.spatialadapter"
PATCH="$ROOT/Patches/spatialadapter-unity66.patch"
MARKER="$DEST/.patched-from"

if [[ -f "$MARKER" && "${1:-}" != "--force" ]]; then
  echo "SpatialAdapter already set up ($(cat "$MARKER")). Use --force to redo."
  exit 0
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Fetching SpatialAdapter from $SDK_REPO @ ${SDK_COMMIT:0:8}..."
git -C "$TMP" init -q
git -C "$TMP" remote add origin "$SDK_REPO"
git -C "$TMP" sparse-checkout set SpatialAdapter
git -C "$TMP" fetch -q --depth 1 --filter=blob:none origin "$SDK_COMMIT"
git -C "$TMP" checkout -q FETCH_HEAD

echo "Applying Unity 6.6 patch..."
git -C "$TMP" apply --whitespace=nowarn --directory=SpatialAdapter "$PATCH"

# Upstream editor tests don't compile when the package is embedded; drop them.
rm -rf "$TMP/SpatialAdapter/Exporter/Editor/ShaderGraph/Tests" \
       "$TMP/SpatialAdapter/Exporter/Editor/ShaderGraph/Tests.meta"

rm -rf "$DEST"
mv "$TMP/SpatialAdapter" "$DEST"
echo "$SDK_COMMIT" > "$MARKER"
echo "Done: $DEST"
