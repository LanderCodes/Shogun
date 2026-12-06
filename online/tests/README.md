# Online tests

- `logic_test.c` - core game logic.
- `smoke_test.c` - SDL render smoke test (dummy video driver).
- `online_test.c` - protocol and loopback matchmaking/server flow.

Run:

```bash
cmake -S online -B online/build
cmake --build online/build -j2
ctest --test-dir online/build --output-on-failure
```
