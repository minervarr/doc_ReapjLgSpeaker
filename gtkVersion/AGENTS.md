# AGENTS.md — GTK frontend

## Mission

This tree is the presentation layer for the LG XBOOM SPP client: a GTK 4 /
libadwaita Python application over the C++17 core in `../ccxxVersion/`. It is
not a second protocol implementation and not a CLI.

The C++ core owns the frame codec, the single 99-row atlas, classification,
session state, the runner and BlueZ RFCOMM. Python owns the GUI, ctypes
marshalling and a small set of payload builders.

## Boundaries

- Do not add protocol tables here. `../ccxxVersion/src/atlas.cpp` is the only
  outbound command table; `../prototype/` is the protocol authority.
- Payload builders in `xboom_gtk/commands.py` are byte-exact ports of frozen
  prototype actions. Every builder needs an exact-frame test and a docstring
  naming the command shape. Do not guess an unknown field.
- Do not edit `../prototype/`, `../ccxxVersion/` or any evidence record from
  this tree. If the C ABI needs a core change, stop and ask; the core has its
  own rules.
- Python dependencies: standard library plus PyGObject/GTK/libadwaita. No pip,
  no JSON-RPC bridge, no network client. The GTK app is the deliberate
  exception to the prototype's stdlib-only rule.
- No telemetry, analytics, accounts, cloud sync, host-media integration or
  background daemon.

## Device discovery

- `devices.py` mirrors the original app's target list: bonded/discovered
  devices whose name starts with `LG `, `LG-`, `A501` or `xboom`, plus the
  last-address preference in `BTControllerService.X`. It cites the narrow
  reopening Evidence in `../prototype/PLAN.md`.
- Startup discovery is read-only (`bluetoothctl show`, `devices`, `info`).
  Classic discovery (`Scan 8 s`) is user-initiated only.
- Never pair, trust, block or auto-connect. Pairing belongs to BlueZ
  (`bluetoothctl`/Blueman). Pressing Connect is the only link action.
- Keep parsing in pure functions with synthetic `bluetoothctl` fixtures; tests
  must not require an adapter or a speaker.

## Layout

- `native/xboom_ffi.{h,cpp}` — C ABI, opaque client, event queue, logging
  transport. Fixed-layout structs are mirrored in `xboom_gtk/ffi.py`.
- `xboom_gtk/profile.py` — build profile, launcher flags and library lookup
  order. The single source of `window.dev`.
- `xboom_gtk/ffi.py` — ctypes definitions and library loading. Keep field order
  and types identical to the C header.
- `xboom_gtk/client.py` — blocking connect, event drain, snapshot and sends.
- `xboom_gtk/devices.py` — BlueZ discovery, target-name filtering, ranking and
  last-address preference. Read-only `bluetoothctl` only; never pairs, trusts
  or connects.
- `xboom_gtk/protocol.py` — atlas enumeration, frame preview, risk checks.
- `xboom_gtk/commands.py` — device-changing payloads.
- `xboom_gtk/state.py` — immutable `SessionState` view.
- `xboom_gtk/window.py` — connection lifecycle, GTK event pump, sends.
- `xboom_gtk/pages/` — one page per module.
- `tests/` — offline `unittest` suite; no speaker, no sockets.

## Build and test

```sh
cd gtkVersion
cmake --preset debug   && cmake --build --preset debug
cmake --preset release && cmake --build --preset release
python3 -m unittest discover -s tests -v
XB_PROFILE=debug python3 -m unittest discover -s tests -v
```

The presets write `build/debug` and `build/release`; the in-place `build/` tree
that predates them is kept and still accepted by the loader. Do not delete it.
`ccxxVersion` is added as a subdirectory with `XBOOM_BUILD_TESTS=OFF` and
`XBOOM_BUILD_EXAMPLES=OFF`. Keep position-independent code enabled for the
static core libraries. The release preset adds `-O3 -DNDEBUG`, LTO when
available, stack protection and `RELRO`/`NOW`.

`xboom_gtk/profile.py` is the only place that decides which library is loaded
and how much UI is shown: `XB_PROFILE=release|debug` (default release),
`XB_DEV=1`, and `xboom-gtk --release|--debug|--dev`. Command-line flags win.
`XB_FFI_LIB` still names one shared object directly. Do not bypass it from a
page or a test.

The release profile is a product UI, not a debug view: no Monitor, no Commands
console, no raw blocks, ids, counters or unresolved toggles. Any new page must
ask `window.dev` before exposing protocol-level material, and `tests/test_ui.py`
must cover both profiles.

C++ style uses this tree's `.clang-format` (LLVM, two spaces, 80 columns):

```sh
clang-format --dry-run --Werror native/*.h native/*.cpp
```

Python style: four spaces, dataclasses for records, type hints on public
functions. Prefer explicit widgets over UI files.

## ABI rules

- `xb_state`, `xb_event`, `xb_command_info`, `xb_inbound_info` and
  `xb_classification` are ABI. Change them only with an `XB_FFI_VERSION` bump,
  a matching `ctypes` update and a size test.
- No callbacks from C++ into Python. Runner callbacks push records into the
  bounded event queue; Python polls them from the GTK main loop.
- Every exported C function catches C++ exceptions. No exception crosses the
  boundary.
- The event queue is bounded. Keep the dropped-event counter visible.
- `xb_client_connect` remains blocking; call it on a worker thread. Do not
  free a client while a connect is in flight.

## Safety

- The initial sequence is read-only: keepalive, automatic App Connect ack,
  full query. Do not add automatic writes or automatic connections.
- Discovery may fill the address and preselect a device; it must never press
  Connect on the user's behalf.
- The native facade refuses `risk_of().risky` commands. Do not add a raw-byte
  send path. Firmware transfer and factory reset stay unavailable.
- Destructive UI actions require explicit confirmation; the EQ reset is the
  only one currently present.
- No automatic reconnect, no firmware upload, no device reset.
- Never claim a hardware result from this tree. State which checks ran and
  that the speaker was not contacted.

## Documentation

Update `README.md` for behavior changes. Record build/test evidence in
`.opencode/status.md` and the project-level `.opencode` files when a mission is
active. Keep `../AGENTS.md`'s project table and commands current.
