# Tests

CMake/CTest tests for the root build.

- `logic_test.c` - board/rules/AI/glyph checks (headless).
- `smoke_test.c` - SDL render smoke/rematch flow using dummy video + software renderer.

Run from repo root:

```bash
cmake -S . -B build
cmake --build build -j2
ctest --test-dir build --output-on-failure
```
