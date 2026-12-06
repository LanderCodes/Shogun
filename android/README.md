# SHOGUN Android

Android port of the `online/` SHOGUN client (SDL2, C). Includes touch input,
Android back-button handling, and internet permission for online matches.

## Requirements

- JDK 17+
- Android SDK (`platforms;android-34`, `build-tools;34.0.0`, `platform-tools`)
- Android NDK 26.3.11579264
- CMake 3.22.1 (Android SDK CMake)

Set `JAVA_HOME` and `ANDROID_HOME`, or place tools under `$HOME/AndroidTools`
as `jdk-*` and `sdk/` (the build script auto-detects that layout).

## Build

```bash
cd android
./build.sh
```

On first run, `./fetch-sdl.sh` (called by `build.sh`) downloads SDL2 2.32.10
into `android/app/jni/SDL/` (gitignored).

Outputs:

```text
android/app/build/outputs/apk/debug/app-debug.apk
```

Install on a connected device/emulator:

```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

Release (unsigned, sign before distribution):

```bash
./build.sh assembleRelease
```

## Notes

- Native sources are compiled from `../online/` (`src/`, `client.c`,
  `protocol.c`, `socket_util.c`) via `app/jni/src/CMakeLists.txt`.
- The online server address is the one compiled into the online client; the
  in-game setup asks for the access token.
- The saved online token is stored in the app's private SDL pref directory on
  Android.
