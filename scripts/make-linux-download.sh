#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Builds the Linux download for a release: dist/WesternWays-Linux.tar.gz
# and dist/WesternWays-Linux-Installer.sh.
#   bash scripts/make-linux-download.sh [TAG]     (default: the newest tag)
# The download holds the app's code from TAG, with the Linux installer
# scripts from the current branch. The starter "western-ways-with-sona" at the top runs it.
set -euo pipefail
cd "$(dirname "$0")/.."
TAG=${1:-$(git describe --tags --abbrev=0)}
OUT=dist; mkdir -p "$OUT"
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
git archive --prefix=WesternWays/ "$TAG" | tar x -C "$W"
mkdir -p "$W/WesternWays/scripts"
cp scripts/build-linux.sh scripts/linux-installer.sh scripts/make-linux-download.sh "$W/WesternWays/scripts/"
cp western-ways-with-sona "$W/WesternWays/western-ways-with-sona"
# Only the starter and the .sh scripts may be marked as programs.
find "$W/WesternWays" -type f ! -name '*.sh' -exec chmod a-x {} +
chmod +x "$W/WesternWays/western-ways-with-sona" "$W/WesternWays"/scripts/*.sh
tar czf "$OUT/WesternWays-Linux.tar.gz" --owner=0 --group=0 --sort=name -C "$W" WesternWays
cp scripts/linux-installer.sh "$OUT/WesternWays-Linux-Installer.sh"
echo "Made $OUT/WesternWays-Linux.tar.gz and $OUT/WesternWays-Linux-Installer.sh from $TAG."
