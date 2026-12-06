#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="$HERE/app/jni/SDL"
VERSION="${SDL2_VERSION:-2.32.10}"
if [ -f "$DEST/CMakeLists.txt" ]; then
    exit 0
fi
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
URL="https://github.com/libsdl-org/SDL/releases/download/release-${VERSION}/SDL2-${VERSION}.tar.gz"
echo "Downloading SDL2 ${VERSION}..."
curl -L --fail --retry 3 -o "$TMP/sdl.tar.gz" "$URL"
tar xzf "$TMP/sdl.tar.gz" -C "$TMP"
cp -r "$TMP/SDL2-${VERSION}" "$DEST"
rm -rf "$DEST/android-project-ant"
