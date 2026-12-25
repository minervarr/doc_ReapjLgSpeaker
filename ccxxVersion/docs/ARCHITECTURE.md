# Architecture

## Goals

- One small C++17 library that another program can link.
- No Python, no CLI, no terminal assumptions.
- Platform-specific I/O isolated behind `ITransport`.
- Deterministic protocol state that is easy to test without Bluetooth.
- A public API a human can read once and an AI can modify without guessing.

## Layers

```
                 application
                     |
        +------------+------------+
        |                         |
   xboom_core                presentation
   frame, atlas,             (application-owned:
   classify, session,         CLI, GUI, JSON, menus)
   runner
        |
        | ITransport
        |
   platform/linux       platform/android (later)
   RFCOMM / BlueZ       BluetoothSocket / JNI
```

Dependency rule: arrows point down. `xboom_core` never includes a platform
header. `platform/linux` includes core headers and POSIX/BlueZ headers.

## Core modules

| Header | Responsibility |
|---|---|
| `types.hpp` | `Byte`, byte views, clock alias, `BluetoothAddress` |
| `frame.hpp` | wire codec, incremental parser, keepalive bytes |
| `atlas.hpp` | command table, enums, major policy, risk metadata |
| `classify.hpp` | structured direction-aware frame classification |
| `session.hpp` | passive protocol state machine |
| `transport.hpp` | platform byte-stream contract |
| `runner.hpp` | optional background I/O and keepalive timer |

There is deliberately no `json`, `cli`, `media` or `devices` module here.

## Frame codec

`frame.hpp` mirrors the wire format:

```
41 54 <model> <cmd> <len> <payload...> <checksum>
checksum = (-(len + sum(payload))) & 0xFF
```

`FrameParser` is incremental. It skips noise, keeps an incomplete candidate for
the next read, and returns bad-checksum frames with `checksum_ok == false`.
The buffer is bounded: a frame can never exceed 261 bytes.

The parser does not validate command semantics. That belongs to the atlas and
the session.

## Atlas and classification

`src/atlas.cpp` contains every outbound `(major policy, cmd)` row the prototype
recovered. The row is data:

- `MajorPolicy::Device` uses the learned model byte (default 7).
- `MajorPolicy::Fixed` uses `fixed_major` (0x00, 0x0D, 0x41, 0x0E, 0x0C).
- `Evidence` distinguishes static reconstruction from observed behavior.
- `note` and `source` preserve provenance; they are `string_view` and do not
  allocate.

`find_outbound(cmd, std::nullopt)` selects device-major rows.
`find_outbound(cmd, 0x0D)` selects a fixed-channel row. This is how the same
command byte can mean different things on different channels.

`classify()` returns a structured `FrameClassification`; it never formats a
human string. Applications can use the label, kind and sub-type as they wish.

## Passive session vs runner

`Session` owns protocol state and nothing else:

```
ingest(bytes, now) -> parsed frames + automatic outbound frames
poll(now)          -> optional keepalive
build_*()          -> frames to send
note_sent(frame)   -> tx count and learned volume update
snapshot()         -> copy of SessionState
```

No socket, no thread, no sleep. Time is passed in, so tests use arbitrary
`Clock::time_point` values and expect exactly the same behavior as production.

`SessionRunner` is a convenience wrapper:

- owns one `ITransport` and one `Session`;
- starts one reader thread and one keepalive timer;
- serializes writes with a mutex;
- calls `Session::ingest` on received bytes;
- sends the auth acknowledgment returned by `ingest`;
- sends the keepalive returned by `poll`;
- invokes callbacks outside the session lock.

Applications with an existing event loop should use `Session` directly. The
runner is optional, not the only supported model.

## Threading rules

- `Session` is internally synchronized. Public methods are safe from multiple
  threads.
- `SessionState` is a value type. `snapshot()` is the only supported way to
  read state while a runner is active.
- `SessionRunner::send()` and `send_raw()` are safe from multiple threads.
- `ITransport::close()` is idempotent and thread-safe. It must wake a blocked
  `receive_some()`.
- `SessionRunner::stop()` is idempotent. Callbacks must not call it
  synchronously.
- Callback exceptions are not caught; callbacks must not throw.

## Error model

- `IoResult` carries `IoStatus`, byte count and `errno`.
- `RfcommError` carries a small code, a message and the OS error.
- `build_frame` throws `std::invalid_argument` only for a payload longer than
  255 bytes, a programmer error.
- The parser and session never throw on malformed input. Malformed frames are
  returned or skipped according to the protocol rules.
- The core never prints or logs. Applications decide what to do with errors.

## Session learning rules

The session mirrors the prototype's observed rules:

| Input | State change |
|---|---|
| `0x03` state block | raw block; if `[FF, 00, ...]`, volume state + reported level |
| `0x02` volume echo | volume state byte and reported/last level |
| `0x16` reply with `[00, major, minor]` | peer id + firmware |
| `0x67` | raw EQ block |
| `0x48` | raw dual-play block |
| `0x49 [00, theme]` | current lighting theme |
| `0x49 [02, ...]` | supported theme list |
| `0x49 [05, theme, count, ...]` | supported colours per theme |
| `0x49 [07, speed, beat, colour]` | Jellybean state |
| `0x69 [00, mood]` | mood supported + current mood |
| `0x69 [02, ...]` | mood supported + list |
| `0x1F [00, preset]` | EQ preset |
| inbound `0x14` with 6 bytes | rate-limited App Connect ack |

Unknown blocks are kept as raw vectors. Do not add speculative decoders.

## Platform contract

`ITransport` is deliberately small:

```cpp
IoResult send_all(ByteSpan);
IoResult receive_some(MutableByteSpan, std::chrono::milliseconds);
void close() noexcept;
bool is_open() const noexcept;
```

`Timeout` is not an error. `Closed` is end of stream. `Error` carries errno.
The runner polls with a bounded timeout and relies on `close()` to interrupt a
blocked read.

## Linux platform

`platform/linux/rfcomm.cpp` is the only file that includes
`bluetooth/bluetooth.h` and `bluetooth/rfcomm.h`. The public namespace is
`xboom::platform::linux_os`; the `_os` suffix avoids GCC's `linux` macro in GNU
extension modes. It provides:

- `BluetoothAddress` conversion (the core type is platform-free);
- nonblocking connect with a timeout, then restore blocking mode;
- `RfcommTransport` with `poll()`-based reads and `MSG_NOSIGNAL` writes;
- `probe_protocol()`: send keepalive, wait for any valid AT frame;
- `connect_speaker()`: preferred channels 1/2/4/13, then 1..30 if allowed;
- `channel_plan()`: pure, testable channel order.

An explicit channel is trusted without probing, matching the prototype. A
discovered channel must answer the keepalive with a valid frame.

## CMake targets

- `xboom_core` — static library by default; `xboom::core`.
- `xboom_platform_linux` — only when BlueZ headers are present;
  `xboom::platform_linux`.
- `xboom_tests` — CTest target.
- `xboom_linux_example` — optional minimal example.

The package is installable and exports both targets. `xboomConfig.cmake`
depends only on `Threads`.

## What is intentionally absent

- CLI/menu/argument parsing.
- JSON output.
- Host media (MPRIS/`playerctl`).
- BlueZ device discovery and ranking.
- btsnoop capture parsing.
- Firmware upload and factory reset.
- Android/Apple platform code.

These are not core protocol concerns. Add them as separate libraries or
application modules, and keep the dependency direction intact.
