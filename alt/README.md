# Alternate builds

Legacy/experimental ports kept for reference. The supported builds are the root
single-player game and `online/`.

- `full-c-no-sound/` - generated C (wasm2c-style) port, no audio.
- `no-sound/` - wasm3-based build, no audio.

These directories may contain their own local build artifacts; root `.gitignore`
ignores their `build/` directories.
