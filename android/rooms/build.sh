#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
TOOLS="${SHOGUN_ANDROID_TOOLS:-$HOME/AndroidTools}"

if [ -z "${JAVA_HOME:-}" ]; then
    JDK="$(find "$TOOLS" -maxdepth 1 -type d -name 'jdk-*' | sort | tail -1)"
    if [ -z "$JDK" ]; then
        echo "JDK not found. Set JAVA_HOME or install a JDK 17+ into $TOOLS." >&2
        exit 1
    fi
    export JAVA_HOME="$JDK"
fi

if [ -z "${ANDROID_HOME:-}" ]; then
    if [ -d "$TOOLS/sdk" ]; then
        export ANDROID_HOME="$TOOLS/sdk"
    else
        echo "Android SDK not found. Set ANDROID_HOME or install it into $TOOLS/sdk." >&2
        exit 1
    fi
fi
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$PATH"

SDL="$HERE/../app/jni/SDL"
if [ ! -f "$SDL/CMakeLists.txt" ]; then
    echo "SDL2 sources not found at $SDL. Build the original android project once first." >&2
    exit 1
fi

if [ "$#" -eq 0 ]; then
    set -- assembleDebug
fi

exec "$HERE/gradlew" --no-daemon "$@"
