# AGENTS.md — xboom core

## Mission

This tree is a reusable C++17 core for the LG XBOOM SPP protocol. It is not a
CLI and must not acquire one. The deliverable is a small, readable library that
another C++ application, an Android JNI layer or another native frontend can
use without dragging in Python, a terminal UI or platform assumptions.

`../prototype` is the reference for protocol facts and its APK decompilation is
closed (2026-10-31). Do not edit `../prototype`, and do not re-derive the
protocol here: this tree consumes the frozen facts and changes only for
implementation or porting reasons. Do not add a Python build step, generator,
test dependency or runtime dependency here.

## Layout and boundaries

- `include/xboom/` and `src/` are platform-free C++17. Standard library only:
  no POSIX, BlueZ, Android, Apple or Windows headers, and no sockets, file
  access, environment lookup, subprocesses or printing. Time enters through
  `Clock::time_point` arguments.
- `platform/linux/` is the only Linux/BlueZ code and depends on the core, never
  the reverse. Its public namespace is `xboom::platform::linux_os`: GCC defines
  a `linux` macro in GNU modes.
- `tests/` is one dependency-free binary using the harness in `tests/test.hpp`.
  `examples/linux_connect.cpp` is a minimal library sample, not a product CLI.
- No I/O on construction: `RfcommTransport::connect()`, `connect_speaker()` and
  `SessionRunner::start()` are the explicit boundaries.
- Do not add a CLI, menu, argument parser, JSON serializer, host-media wrapper
  or third-party test framework. Keep the zero-dependency test harness.

## Build and test

```sh
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build
ctest --test-dir build --output-on-failure
```

- The test binary has no filter: `./build/xboom_tests` runs all groups. To add a
  test group, add its source to `CMakeLists.txt` if it is a new file, declare it
  in `tests/test.hpp`, define it in `tests/test_*.cpp`, and register it in
  `tests/test_main.cpp`.
- `CMakeLists.txt` uses explicit source lists, no globbing or codegen. Add every
  new core or platform source file there.
- `xboom_platform_linux` is built only when the BlueZ headers compile. Without
  them the platform target and example are skipped, and `tests/test_rfcomm.cpp`
  compiles its no-platform stub (`XBOOM_HAVE_PLATFORM_LINUX` undefined). CMake
  caches this probe, so use a fresh build dir after installing the headers.
- Options (default): `XBOOM_BUILD_TESTS=ON`, `XBOOM_BUILD_EXAMPLES=ON`,
  `XBOOM_PLATFORM_LINUX=ON`, `BUILD_SHARED_LIBS=OFF`, `XBOOM_SANITIZE=OFF`.
  `XBOOM_SANITIZE` adds ASan+UBSan, not TSan; TSan needs raw
  `-fsanitize=thread` flags. See `docs/VERIFICATION.md` for exact commands.
- Keep tests deterministic: use explicit `Clock::time_point` values instead of
  sleeps. Runner tests use a fake transport and bounded condition-variable
  waits. CTest does not run the example.

## Protocol authority

- `docs/PROTOCOL.md` is the claim ledger. Keep observed, derived and inferred
  claims separate. Never promote an inference because a payload "looks right".
- `src/atlas.cpp` is the single outbound command table. Do not create a second
  command-name list. The table is hand-translated and `tests/test_atlas.cpp`
  pins its 99-row count; update that test deliberately when the table changes.
- `find_outbound()` is channel-aware: `std::nullopt` selects the device-major
  row and a byte selects that fixed major. The same command can have rows on
  several channels; use `find_outbound_any()` only for labels.
- The session learning rules mirror the prototype's observed behavior. If you
  change a rule, update `docs/PORTING.md` and add a test.
- Unknown data stays raw. The 38-byte EQ block, the 101-byte and 16-byte
  capability blobs and the `g6.l.D/E/F` inbound map are not decoded. Do not
  invent field meanings.
- Direction is a separate namespace. Inbound `0x0B` is a keepalive reply or a
  pause request, not "pause"; inbound `0x14` is App Connect, not the sleep
  timer. Use `classify()` and the inbound table.

## Session and threading contract

- `Session` is a passive, internally synchronized state machine. It never
  sleeps, reads or writes; `ingest()` and `poll()` take time as an argument.
- Bad-checksum frames are returned and counted in rx diagnostics, but never
  affect learned protocol state or trigger an App Connect ack.
- `SessionRunner` is optional. It owns one transport, reads in a background
  thread, sends keepalives on a timer and serializes all writes. While it runs,
  the reader owns the received stream; do not call `session().ingest()`.
- `connect_speaker()` returns probe bytes in `initial_bytes` for a discovered
  channel. Ingest them and send `automatic_outbound` before `start()` (`send()`
  works before start); otherwise the App Connect handshake is lost.
- `SessionRunner::send()` rebuilds the frame from `model`, `cmd` and `payload`
  and ignores `raw`. `send_raw()` updates neither learned state nor counters.
- `Session::note_sent()` counts successful sends and learns `last_volume` from
  a valid `0x02`; the runner calls it after a successful transport send.
- The only automatic sends are the keepalive (first immediately, then each
  `keepalive_interval`) and the App Connect ack, rate-limited by
  `auth_ack_interval` (default 5 s; acking each repeat creates a tight loop).
- `ITransport::close()` must be idempotent, thread-safe and wake a blocked
  `receive_some()`. `SessionRunner::stop()` is idempotent.
- Callbacks run on runner threads. They must not throw, call `stop()` or destroy
  the runner synchronously.
- There is no automatic reconnect; create a new transport and runner after a
  failure.

## Safety

- Firmware transfer and factory/reset are not implemented. `risk_of()` is
  metadata; do not turn it into a sending API without a design decision.
- No hardware commands in the default test suite. Running the example against a
  real speaker is a separate manual action requiring the user's approval.
- Do not hardcode a speaker MAC in library code; the example uses a placeholder.
- Preserve caller-selected addresses and bytes. The core does not redact or
  normalize them beyond `BluetoothAddress` parsing.

## Style

- Types `PascalCase`; functions and variables `snake_case`; private members
  trailing underscore.
- `enum class` for every enum; `std::optional` for absence; `std::variant`
  only for genuine alternatives.
- `ByteSpan`/`MutableByteSpan` are non-owning public byte views (C++17 has no
  `std::span`). Document lifetime when it is not obvious.
- `#pragma once` for headers; macros only in the test harness and its platform
  guards; no `using namespace` in headers.
- Comments explain why and cite protocol evidence; do not narrate the code.

Formatting uses the repo `.clang-format` (LLVM, 2 spaces, 80 columns). It is
not wired into CTest; run it before finishing:

```sh
clang-format --dry-run --Werror include/xboom/*.hpp src/*.cpp \
  platform/linux/include/xboom/platform/linux/*.hpp \
  platform/linux/src/*.cpp tests/*.hpp tests/*.cpp examples/*.cpp
```

## Adding a platform

1. Implement `ITransport` in a new `platform/<os>/`; keep OS headers out of the
   public header where possible.
2. Honor the `close()` contract and return `Timeout`, `Closed` and `Error`
   accurately.
3. Add an example only if it is a minimal library usage sample, not a product
   CLI.
4. Document limitations and whether hardware tests ran.

The BlueZ check in `CMakeLists.txt` is order-sensitive because
`bluetooth/rfcomm.h` is not self-contained: include `<cstdint>`,
`<bluetooth/bluetooth.h>`, then `<bluetooth/rfcomm.h>`.

## Documentation

Update the relevant file when behavior changes:

- `docs/ARCHITECTURE.md` — layers, ownership, threading.
- `docs/PROTOCOL.md` — wire facts, evidence levels, unknowns.
- `docs/API.md` — public types and lifecycle.
- `docs/PORTING.md` — what was ported, what was intentionally left out.
- `docs/VERIFICATION.md` — commands actually run and their results.
- `README.md` — build and target overview.

State clearly which checks ran. "Not executed" is required for hardware tests.
