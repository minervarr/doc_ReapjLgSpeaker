# XBOOM Control — GTK4 frontend

A Linux GTK 4 / libadwaita frontend for the LG XBOOM SPP client. It is a
presentation layer over the C++17 core in `../ccxxVersion/`; the protocol
implementation stays there.

```
GTK4 + libadwaita (Python 3.14, PyGObject)
        │ ctypes (Python stdlib)
        ▼
libxboom_ffi.so        native/xboom_ffi.cpp
        │ C++17
        ▼
xboom_core + xboom_platform_linux        ../ccxxVersion, unchanged
```

## Status

- Offline build and 84 tests pass on 2026-10-31, in both profiles.
- The default profile is `release`: an optimised native library and a plain
  speaker UI without the frame monitor, the atlas console or raw hex blocks.
  `--debug` (or `XB_PROFILE=debug`) keeps the developer pages and the
  unoptimised library; `--dev` shows the developer pages over the release
  build.
- Discovery and selection are read-only. The app preselects a speaker but never
  auto-connects or auto-pairs; pressing Connect is always required.
- No SPP/RFCOMM link was opened while verifying this tree. Read-only discovery
  found the PL7 while it was already connected to the host at A2DP level; that
  is host state, not an app action.
- Firmware transfer, factory reset, raw-byte sends and mood lighting writes are
  not exposed. The native client refuses firmware (`0x0E`) and the whole
  factory/reset command family (`0x46`).

## Requirements

System packages (Arch names; no pip):

```
gtk4 libadwaita python-gobject bluez bluez-utils cmake ninja gcc
```

Python 3.10+ (3.14 tested), PyGObject 3.58, GTK 4.24, libadwaita 1.10,
CMake 3.20+, Ninja, BlueZ (`bluetoothctl` and `bluetooth/rfcomm.h`).

The core is built from `../ccxxVersion` by this project's CMake. `ccxxVersion`
does not acquire a Python or GTK dependency.

## Build

```sh
cd LG_DECOMP/gtkVersion
cmake --preset release
cmake --build --preset release
```

`--preset debug` builds an unoptimised library with symbols instead. Both
presets write under `build/`: `build/release/lib/libxboom_ffi.so` and
`build/debug/lib/libxboom_ffi.so`. The older in-place `build/` tree is still
accepted by the loader as a fallback, so an existing checkout keeps working.

The release preset uses `-O3 -DNDEBUG`, link-time optimisation when the
toolchain supports it (`check_ipo_supported`), stack protection
(`-fstack-protector-strong`, `-fstack-clash-protection`) and `RELRO`/`BIND_NOW`.
The debug preset keeps `-O0 -g`. Both link the core as position-independent
static libraries into the shared facade.

## Run

```sh
./xboom-gtk              # release profile: simple UI
./xboom-gtk --debug      # debug build and developer pages
./xboom-gtk --dev        # release build, developer pages on
./xboom-gtk --version    # profile and loaded library path
```

or:

```sh
python3 -m xboom_gtk
```

The flags correspond to `XB_PROFILE=release|debug` and `XB_DEV=1`;
command-line flags win. The library is searched in the selected profile's tree
first, then the legacy `build/lib` tree, then the other profile. Set
`XB_FFI_LIB=/path/to/libxboom_ffi.so` to bypass that search entirely. If the
requested build tree is missing, the launcher prints one line to stderr and
uses the library it found.

| | Release (default) | Debug |
|---|---|---|
| Native library | `build/release`, optimised, LTO | `build/debug`, `-O0 -g` |
| Pages | Connection, Overview, Volume, Lighting, Equalizer, Settings, About | all nine pages, including Monitor and Commands |
| Overview | names, learned values | model/peer bytes, state byte, counters, raw reply blocks |
| Connection | detected speaker, filter, last used, Advanced | same plus channel/scan/address in the main group |
| Lighting / EQ | names and colours only | theme ids, capability reply, preset id, raw EQ block |
| Settings | labelled settings; the unresolved group is hidden | plus the unresolved toggles |
| About | version and scope | Python/GTK/ABI/atlas versions and the library path |

`--dev` is the supported way to inspect frames while running the optimised
library; `--debug` also changes the library.

The last speaker address is stored in
`$XDG_CONFIG_HOME/xboom-gtk/config.ini` (default `~/.config/xboom-gtk/`).
Only that address is written: no frames, logs, credentials or telemetry.

## Device discovery

On first show, the Connection page runs a read-only `bluetoothctl` query and
fills the speaker list, preferring:

1. a connected device with SPP and an LG/XBOOM/A501 name,
2. another connected SPP device,
3. a paired SPP device,
4. the last address stored in the config file.

The list is filtered to the original app's name prefixes (`LG `, `LG-`,
`A501`, `xboom`) by default; switch "Only LG / XBOOM devices" off to see every
known device. The recommended device is preselected and its address is
auto-filled, so normal use needs no MAC typing.

- **Refresh** re-reads BlueZ's known-device cache.
- **Scan 8 s** runs a classic discovery. It does not pair or connect.
- Pairing stays in BlueZ (`bluetoothctl` or Blueman). The app never pairs,
  trusts or connects automatically.
- `connected` in the list means a Bluetooth profile (for example A2DP) is up;
  the SPP link is still created only by the Connect button.

This mirrors the original Android app's bonded/discovered-device filters and
last-address preference; the reopening record and Evidence IDs are in
`../prototype/PLAN.md` and
`../prototype/evidence/rea-2026-10-31-device-selection.json`.

## Test

```sh
python3 -m unittest discover -s tests -v
XB_PROFILE=debug python3 -m unittest discover -s tests -v
```

The suite needs no speaker. It checks:

- C/Python ABI structure sizes and a frame round-trip;
- the 99-row atlas, classification and risk metadata;
- exact payload bytes for lighting, Jellybean, EQ, settings and sleep;
- profile parsing, flag stripping and library lookup order;
- BlueZ `bluetoothctl` parsing, target-name filtering, ranking and last-address
  preference, using synthetic output and a fake runner;
- snapshot conversion and configuration;
- GTK page construction in both profiles when a display is available (skipped
  otherwise), including which developer surfaces a profile exposes.

The tests do not exercise RFCOMM or a real speaker.

## What the UI does

Seven pages are always present; Monitor and Commands are developer pages
shown by `--debug` or `--dev`.

| Page | Purpose |
|---|---|
| Connection | Detected speaker, connect/disconnect. Address, RFCOMM channel, scan-all, timeouts and session defaults live under Advanced (the main group in debug). |
| Overview | Learned firmware, volume and lighting/EQ state. Debug adds model/peer bytes, counters and raw reply blocks. |
| Volume | Slider/spin bounded by `volume_max`, one-step buttons, apply. Debug adds the state byte, maximum and last-sent level. |
| Lighting | Device-advertised LED themes, party beat/flicker, Jellybean colour/speed/beat; capability refresh. Debug adds theme ids and the capability reply. |
| Equalizer | Known presets `0x02` Standard and `0x91` Custom (hardware-verified), `0x88` Sound Boost (app/CLI mapping). Debug adds an arbitrary ID spin and the raw 38-byte status block. Confirmed user-EQ reset. |
| Settings | Settings-channel toggles/enums/numbers and the sleep timer. Debug adds the unresolved toggles. |
| Monitor | Debug only. TX/RX frame table with classification, payload, raw bytes, filters, follow, 2000-row cap. |
| Commands | Debug only. Searchable 99-row atlas with payload shape, channel, evidence and provenance; framed preview and send. |
| About | Version and scope. Debug adds Python/GTK/ABI/atlas versions, the profile and the loaded library. |

The initial connection sends only the keepalive, the automatic App Connect
ack and the read-only full query. Every other frame is user-initiated and
appears in the monitor, including keepalives and acks.

### Settings and evidence

The settings page is write-only: the speaker does not report most values, so a
switch shows the value that will be sent, not the device's current state. Only
`0x06` and `0x2D` were written on hardware on 2026-10-24; the other rows are
static reconstructions. The five unresolved toggles (`0x07`, `0x1D`, `0x33`,
`0x36`, `0x4B`) keep their numeric names and appear only in the debug profile.

The EQ block (`0x67`, 38 bytes) and capability blobs are shown raw only in the
debug profile. Lighting mood controls are not implemented in this build.

## Native facade

`native/xboom_ffi.h` is a versioned C ABI. `native/xboom_ffi.cpp` adds:

- an opaque `xb_client` that owns `SessionRunner` and the RFCOMM transport;
- a bounded event queue filled by runner callbacks, so no Python is called
  from a C++ thread;
- a logging `ITransport` wrapper so every write, including keepalives and App
  Connect acks, is visible in the monitor;
- fixed-layout `xb_state` and `xb_event` records mirrored by `ctypes`;
- refusal of risky commands before a frame is built.

`xb_sizeof_*` and the `struct_size` fields let `tests/test_ffi.py` detect layout
drift. Changing a structure requires a `XB_FFI_VERSION` bump and a matching
Python update.

Threading:

- `xb_client_connect` is blocking; the window runs it on a worker thread.
- `xb_client_poll_event`, `snapshot` and `send_*` run on the GTK thread.
- `close()` waits for a connect attempt instead of freeing the client under a
  running C++ call.
- There is no automatic reconnect; create a new client.

## Safety and limits

- The speaker accepts one SPP client. Close the phone app or disconnect the
  phone first, or the probe will fail.
- No telemetry, accounts, cloud sync, firmware upload or network calls.
- No raw-byte escape hatch in the GUI. The command console sends framed
  commands only and is risk-gated by the native client.
- The app does not connect or write automatically. Keepalive and the App
  Connect ack are protocol requirements; everything else is a user action.
- Device discovery is automatic and read-only; pairing remains external. The
  `Scan 8 s` path was unit-tested but not exercised against a live adapter.
- Host media control (MPRIS), DJ mode, karaoke, woofer, dot animation,
  ultragear, one-touch, dual-play, radio and USB pages are not implemented.
- The UI was not driven against a real PL7 by this implementation. See
  `../prototype/PLAN.md` for the hardware checks that were actually done.

## Layout

```
gtkVersion/
  CMakeLists.txt
  CMakePresets.json         debug and release build trees
  xboom-gtk                 launcher
  native/xboom_ffi.h        C ABI
  native/xboom_ffi.cpp      runner, event queue, logging transport
  xboom_gtk/profile.py      profile, flags and library lookup
  xboom_gtk/ffi.py          ctypes mirror and library loader
  xboom_gtk/client.py       connect/event/send wrapper
  xboom_gtk/devices.py      BlueZ discovery, target filter and ranking
  xboom_gtk/commands.py     payload builders (byte-exact ports)
  xboom_gtk/protocol.py     atlas, frame preview, risk helpers
  xboom_gtk/state.py        SessionState view
  xboom_gtk/window.py       main window, pump, connection lifecycle
  xboom_gtk/pages/          one module per page
  tests/                    offline unittest suite
```

Protocol authority remains `../prototype/` and
`../ccxxVersion/src/atlas.cpp`. The Python payload builders are ports pinned by
tests; they do not introduce a second command table.
