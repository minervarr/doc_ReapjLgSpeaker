# API

All public headers are under `include/xboom/` and use the `xboom` namespace.
The Linux platform headers use `xboom::platform::linux_os`. The `_os` suffix is
deliberate: GCC defines a `linux` macro in GNU extension modes, and consumers
must be able to include the header without a preprocessor collision.

## Byte views

C++17 has no `std::span`. `ByteSpan` and `MutableByteSpan` are tiny non-owning
views:

```cpp
std::vector<xboom::Byte> payload = {0x1E, 0x0F};
xboom::ByteSpan span(payload);        // valid while payload lives
xboom::ByteSpan empty;
```

They are accepted by value and never retain ownership.

## Frames

```cpp
#include "xboom/frame.hpp"

std::vector<xboom::Byte> raw =
    xboom::build_frame(0x07, 0x02, xboom::ByteSpan(payload));
// 41 54 07 02 02 1e 0f d1

xboom::ParseResult parsed = xboom::parse_stream(xboom::ByteSpan(raw));
if (!parsed.frames.empty()) {
  const xboom::Frame& frame = parsed.frames[0];
  if (frame.checksum_ok) {
    // frame.model, frame.cmd, frame.payload, frame.raw
  }
}
```

`build_frame()` throws `std::invalid_argument` when the payload is longer than
255 bytes. `parse_stream()` and `FrameParser` never throw on malformed input.

For a socket loop, keep one parser:

```cpp
xboom::FrameParser parser;
for (;;) {
  std::size_t n = read_some(buffer);
  for (const xboom::Frame& frame : parser.feed({buffer, n})) {
    // ...
  }
}
```

The parser keeps an incomplete frame for the next call. `parser.buffered()`
exposes the tail.

## Atlas

```cpp
#include "xboom/atlas.hpp"

const xboom::CommandInfo* volume =
    xboom::find_outbound(0x02, std::nullopt); // device-major
const xboom::CommandInfo* sleep =
    xboom::find_outbound(0x14, 0x0D);          // fixed major 0x0D
const xboom::CommandInfo* keepalive =
    xboom::find_outbound(0x0B, 0x00);

for (const xboom::CommandInfo& command : xboom::outbound_commands()) {
  // command.cmd, name, payload, feature, source, evidence
}
```

`std::nullopt` means "device-major row"; a byte means "fixed-major row". This
is necessary because the same command byte can exist on several channels.

`xboom::risk_of(cmd, payload)` reports firmware/factory-reset risk. It is
metadata, not a sending API.

Generic builders use the atlas policy explicitly:

```cpp
// LED theme: 0x49 [00, theme]
std::vector<xboom::Byte> payload = {
    0x00, static_cast<xboom::Byte>(xboom::LightingTheme::Party)};
xboom::Frame theme = session.build_command(0x49, payload);

// Settings channel: 0x0D / 0x06 [on]
xboom::Frame beep = session.build_command(0x06, std::vector<xboom::Byte>{0x01},
                                          0x0D);
```

## Classification

```cpp
#include "xboom/classify.hpp"

xboom::FrameClassification info =
    xboom::classify(frame, xboom::Direction::Inbound);
// info.kind, info.label, info.subtype
```

The classifier is direction-aware and returns data, not formatted text.
Applications format their own logs or UI labels.

## Session

```cpp
#include "xboom/session.hpp"

xboom::SessionConfig config;
config.model = 0x07;
config.volume_state = 0x1E;
config.volume_max = 30;
config.keepalive_interval = std::chrono::seconds(3);
config.auth_ack_interval = std::chrono::seconds(5);

xboom::Session session(config);

xboom::Frame volume = session.build_volume(15);
// send volume.raw through your transport
session.note_sent(volume);

xboom::IngestResult result =
    session.ingest(received_bytes, xboom::Clock::now());
for (const xboom::Frame& frame : result.frames) {
  // parsed frames, including bad checksums
}
for (const xboom::Frame& ack : result.automatic_outbound) {
  // send the App Connect ack if present
}

std::optional<xboom::Frame> keepalive = session.poll(xboom::Clock::now());
```

### Contract

- `Session` performs no I/O and never sleeps.
- All public methods are thread-safe.
- The first `poll()` returns a keepalive immediately; later calls respect
  `keepalive_interval`.
- `ingest()` returns an auth ack at most once per `auth_ack_interval`.
- Bad-checksum frames are returned but do not change state and do not trigger an
  ack.
- `note_sent()` increments `tx_count` and learns `last_volume` from a valid
  `0x02` frame.
- `next_volume_step()` returns `std::nullopt` until the model has reported a
  level. Do not invent one.
- `snapshot()` returns a copy of `SessionState` with all learned fields and raw
  blocks.

Config validation: `volume_max` must be 1..255; intervals must not be negative.
Invalid config throws `std::invalid_argument`.

## Transport

Implement this to add a platform:

```cpp
class ITransport {
public:
  virtual IoResult send_all(ByteSpan data) = 0;
  virtual IoResult receive_some(MutableByteSpan buffer,
                                std::chrono::milliseconds timeout) = 0;
  virtual void close() noexcept = 0;
  virtual bool is_open() const noexcept = 0;
};
```

`receive_some()` returns:

- `Ok` with `bytes > 0` when data arrived;
- `Timeout` when nothing arrived before the deadline;
- `Closed` at end of stream;
- `Error` with `system_error` set.

`close()` must be idempotent, safe from another thread and must wake a blocked
`receive_some()`.

## Runner

```cpp
#include "xboom/runner.hpp"

xboom::RunnerCallbacks callbacks;
callbacks.on_frame = [](const xboom::Frame& frame) { /* ... */ };
callbacks.on_closed = [] { /* peer closed */ };
callbacks.on_error = [](const xboom::IoResult& error) { /* ... */ };

xboom::SessionRunner runner(std::move(transport), config, callbacks);
runner.start();

runner.send(runner.session().build_volume(15));
xboom::SessionState state = runner.snapshot();

runner.stop();
```

- `start()` requires an open transport.
- While the runner is started, the reader owns the received byte stream. Do not
  call `session().ingest()` manually; use `snapshot()` for reads and `send()`
  for writes. Feed probe bytes before `start()`.
- `send()` serializes writes and counts tx on success. It is allowed before
  `start()`, which is useful for sending an App Connect ack parsed from the
  connection probe.
- `send_raw()` sends exact bytes and does not update learned state or counters.
- `stop()` is idempotent, closes the transport and joins both threads.
- Callbacks run on runner threads. Do not call `stop()` or destroy the runner
  synchronously from a callback.
- `on_closed` is emitted at most once when the peer closes the link. A local
  `stop()` does not emit it.
- There is no automatic reconnect. Create a new transport and runner.
- `SessionRunner::send()` rebuilds the frame from `model`, `cmd` and `payload`;
  it does not use `frame.raw`.

## Linux platform

```cpp
#include "xboom/platform/linux/rfcomm.hpp"

xboom::platform::linux_os::ConnectOptions options;
options.address = *xboom::BluetoothAddress::parse("AA:BB:CC:DD:EE:FF");
options.connect_timeout = std::chrono::seconds(8);
options.probe_timeout = std::chrono::milliseconds(1500);

xboom::platform::linux_os::ConnectedSpeaker speaker =
    xboom::platform::linux_os::connect_speaker(options);

// Feed probe bytes to the session before starting the runner.
xboom::IngestResult handshake = runner.session().ingest(
    xboom::ByteSpan(speaker.initial_bytes), xboom::Clock::now());
```

- `channel_plan()` returns the exact order `connect_speaker()` will try.
- An explicit `options.channel` is trusted without a probe and yields empty
  `initial_bytes`.
- Otherwise each channel must answer the keepalive with a valid frame.
- `RfcommError` carries a code, a message and `errno`.
- `RfcommTransport` uses `poll()` for reads and restores blocking mode after a
  nonblocking connect.

## CMake

```cmake
find_package(xboom CONFIG REQUIRED)
target_link_libraries(my_app PRIVATE xboom::core)
# Linux only:
target_link_libraries(my_app PRIVATE xboom::platform_linux)
```

The package requires `Threads`. No other dependency is exported.

## ABI and ownership

- `Frame`, `SessionState` and the atlas rows are value types / static data.
- `Session` and `SessionRunner` are non-copyable and non-movable.
- `SessionRunner` owns its transport (`std::unique_ptr`).
- `RfcommTransport` owns its file descriptor and closes it in the destructor.
- `BluetoothAddress` is a value type with no BlueZ dependency.
- A C ABI facade is not implemented yet; add it as a separate target when a
  non-C++ consumer needs one.
