# Porting notes

This tree is a focused core port of `../prototype`, not a line-by-line
translation of the Python tools. The prototype remains the reference for the
full analysis and for behavior that was not brought over.

## Module mapping

| Python prototype | C++ core | Status |
|---|---|---|
| `xboom_proto.py` | `frame.hpp`, `classify.hpp` | ported; structured classification replaces `describe`/`fmt` |
| `xboom_atlas.py` | `atlas.hpp`, `src/atlas.cpp` | ported manually; all 99 outbound rows, inbound labels, enums, risk metadata |
| `xboom_session.py` | `session.hpp`, `runner.hpp` | split into a passive state machine and an optional background runner |
| `xboom_link.py` | `platform/linux/rfcomm.hpp/.cpp` | ported for Linux/BlueZ |
| `xboom_devices.py` | — | not ported; device selection is application policy |
| `xboom_media.py` | — | not ported; host media control is not speaker protocol |
| `xboom_capture.py` | — | not ported; btsnoop analysis is a separate future module |
| `xboom_cli.py` | — | not ported; no CLI in this tree |
| `xboom.py` | — | not ported; no menu in this tree |
| `xboomctl.py` | — | not ported; legacy CLI |
| `tests/test_xboom_*.py` | `tests/*.cpp` | behavior ported for the core; runner tests use a fake transport |

## Intentional differences

### 1. Session is passive by default

The Python `Session` owns a socket, threads and callbacks. The C++ `Session`
owns protocol state only. Time is an argument, so the state machine is
deterministic and testable.

`SessionRunner` restores the convenience behavior for applications that want
background I/O. It is optional; an application with its own event loop can use
`Session` directly.

### 2. Bad checksums do not become state

Python parsed a frame and then learned from it even when `ok` was false. The
C++ session returns bad frames to the caller but does not learn from them, count
them for automatic actions or send an App Connect ack for them. This is a
deliberate safety hardening. It is the one place where behavior differs from
the prototype without a protocol reason.

### 3. Counters count successful sends

Python incremented `tx` before attempting a write. `Session::note_sent()`
increments after a successful transport send (called by the runner). A failed
write is not counted. The difference is only visible in diagnostics.

### 4. No reconnect helper

The prototype had a best-effort `Session.reconnect()`. It was never exercised
on hardware. The C++ runner does not reconnect automatically; create a new
transport and runner. This keeps lifecycle ownership explicit.

### 5. No monitor/history/dry-run

The prototype's monitor flags, history deque and dry-run mode were CLI/menu
concerns. The core returns frames to the caller; applications can keep their
own history and decide how to display them. `send_raw()` is available for
experiments, but the core does not have a dry-run mode.

### 6. No human formatting

`describe()`/`fmt()` produced CLI text. The C++ core exposes
`FrameClassification`, atlas labels and raw payload bytes. Applications format
their own output. This keeps the core free of locale, width and color policy.

### 7. Atlas data is compiled in

`src/atlas.cpp` is a manually translated table, not generated at build time.
This keeps the build free of Python and makes the data reviewable as C++. A
test checks the row count, key rows, enum values, major policies and risk
metadata. When the prototype atlas changes, update the C++ table deliberately
and extend the tests.

## Behavior preserved

- Frame layout and checksum.
- Incremental parsing with resynchronization on `41 54`.
- Keepalive bytes `41 54 00 0b 00 00`, first sent immediately by the runner.
- App Connect ack payload `[01, mac0..mac5]`, rate-limited to 5 s by default.
- State learning from `0x02`, `0x03`, `0x16`, `0x49`, `0x69`, `0x67`, `0x48`
  and `0x1F`.
- Volume range and learned volume readback.
- Full connection query order (`build_full_query()`).
- Major policy: device-major rows use the learned model; settings/sleep/USB/
  controller/firmware rows use fixed majors.
- Risky command metadata for `0x0E` and `0x46`.
- Direction-aware labels and the keepalive-reply special case.
- Linux channel order 1, 2, 4, 13, then 1..30; an explicit channel is trusted.

## Deliberately not implemented

- firmware transfer and factory reset;
- btsnoop/H4/L2CAP/RFCOMM capture parsing;
- BlueZ device discovery (`bluetoothctl`), ranking and cache;
- MPRIS/`playerctl` host media control;
- CLI/menu/JSON/dry-run/prompts;
- Android/Apple platform adapters;
- a C ABI facade.

These are separate concerns. Add them as separate modules/targets; do not move
them into `xboom_core`.

## Evidence and unknowns

The C++ docs keep the prototype's evidence discipline:

- `docs/PROTOCOL.md` marks observed, derived and inferred claims.
- Raw unknown blocks stay raw: 38-byte EQ block, 101/16-byte capability blobs,
  and the incomplete inbound map.
- The core does not invent field names or payload meanings.
- The PL7 hardware facts are copied from the prototype's observed section; no
  new hardware tests were run for this port.

## Verification

The C++ test suite covers the pure core behavior and the runner with a fake
transport:

- frame vectors from the prototype tests and hardware observations;
- split reads, garbage, bad checksums and maximum payload;
- atlas row count, lookup by major policy, risk metadata and enum values;
- direction-aware classification;
- session learning, auth-ack rate limit, keepalive timing, volume clamp/step,
  full query order and concurrent snapshots/builders;
- runner start/stop, keepalive, auth ack, send counting and peer close;
- Linux address parsing, channel plan and protocol probe.

Hardware tests were **not executed**. The example is intentionally read-only
after the handshake and is not part of CTest. The exact commands and results
from this port are recorded in `docs/VERIFICATION.md`.
