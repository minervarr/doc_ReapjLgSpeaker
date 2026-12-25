# xboom core (C++17)

A reusable C++17 implementation of the LG XBOOM SPP protocol. It is a library,
not a command-line application. There is no Python dependency, no argument
parser, no menu and no JSON formatting in this tree.

The core owns protocol knowledge and session state. Platform code owns the
operating-system details. The first platform implementation is Linux/BlueZ
RFCOMM; an Android implementation can follow without touching the core.

## Status

- `xboom_core`: frame codec, command atlas, structured classification, passive
  session state machine, optional background runner.
- `xboom_platform_linux`: RFCOMM transport, channel probe and channel plan.
- Tests: pure function tests plus fake-transport runner tests. No hardware is
  required and no frame is sent to a real speaker by the test suite.
- Not included: CLI, menu, JSON output, host media control, BlueZ device
  discovery policy, btsnoop analysis, firmware upload. Those are application
  concerns or later, separate modules.

The protocol reconstruction is based on the `../prototype` analysis. That
directory is the reference and is not modified by this project.

## Requirements

- C++17 compiler
- CMake 3.20 or newer
- Ninja (recommended)
- Linux with BlueZ development headers (`bluetooth/bluetooth.h` and
  `bluetooth/rfcomm.h`) for `xboom_platform_linux`
- POSIX threads

`xboom_core` builds on any platform with a C++17 standard library and threads.
If the BlueZ headers are absent, the Linux platform target is skipped with a
warning and the core still builds.

## Build

```sh
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build
ctest --test-dir build --output-on-failure
```

Add `-DBUILD_SHARED_LIBS=ON` to build shared libraries instead of the default
static libraries.

Sanitizers:

```sh
cmake -S . -B build-asan -G Ninja \
  -DCMAKE_BUILD_TYPE=Debug -DXBOOM_SANITIZE=ON
cmake --build build-asan
ctest --test-dir build-asan --output-on-failure
```

## Targets

| Target | Purpose |
|---|---|
| `xboom_core` | portable protocol/session library |
| `xboom_platform_linux` | Linux/BlueZ RFCOMM transport |
| `xboom_tests` | C++ test harness |
| `xboom_linux_example` | minimal usage example; not a product CLI |

## Minimal API

```cpp
#include "xboom/frame.hpp"
#include "xboom/session.hpp"

xboom::Session session;                  // model 7, state 0x1E, volume max 30
xboom::Frame volume = session.build_volume(15);
// volume.raw == 41 54 07 02 02 1e 0f d1

auto replies = session.ingest(xboom::ByteSpan(received_bytes),
                              xboom::Clock::now());
for (const xboom::Frame& frame : replies.frames) {
  // inspect frame.payload, frame.checksum_ok
}
```

With a transport:

```cpp
#include "xboom/platform/linux/rfcomm.hpp"
#include "xboom/runner.hpp"

xboom::platform::linux_os::ConnectOptions options;
options.address = *xboom::BluetoothAddress::parse("AA:BB:CC:DD:EE:FF");

auto speaker = xboom::platform::linux_os::connect_speaker(options);
xboom::SessionRunner runner(std::move(speaker.transport), {});

// Probe bytes may contain an App Connect request. Feed them before the runner
// starts so the handshake and its rate-limited ack are not lost.
xboom::IngestResult handshake = runner.session().ingest(
    xboom::ByteSpan(speaker.initial_bytes), xboom::Clock::now());
for (const xboom::Frame& ack : handshake.automatic_outbound) {
  (void)runner.send(ack); // send() is allowed before start()
}
runner.start();
```

See `docs/API.md` for the full lifecycle, threading rules and examples.

## Manual

`docs/xboom-core.tex` is a printable, two-column LuaLaTeX manual covering the
protocol, the session model and the Linux transport. It is self-contained and
uses no generated assets; build it from `docs/` with `lualatex xboom-core.tex`
until the log no longer asks for a rerun (usually three passes). The PDF is a
derived artifact and is not tracked.

## Layout

```
include/xboom/          public core headers
src/                    core implementation
platform/linux/         Linux/BlueZ platform implementation
tests/                  dependency-free C++ tests
examples/               minimal usage example
docs/                   architecture, protocol, API, porting, verification, manual
```

## CMake package

The project installs an exportable package:

```sh
cmake --install build --prefix /some/prefix
```

```cmake
find_package(xboom CONFIG REQUIRED)
target_link_libraries(my_app PRIVATE xboom::core)
# optionally: xboom::platform_linux
```

## Safety and evidence

- The wire format and the hardware-observed frames come from the prototype
  analysis. `docs/PROTOCOL.md` distinguishes observed, inferred and unknown.
- The core does not implement firmware upload or factory reset. The atlas only
  carries risk metadata for those command families.
- `Session` ignores frames with a bad checksum for state learning and automatic
  actions. The frames are still returned to the caller.
- Nothing opens a Bluetooth connection implicitly. `RfcommTransport::connect()`
  and `connect_speaker()` are explicit calls; `SessionRunner::start()` is the
  explicit boundary for background I/O.
