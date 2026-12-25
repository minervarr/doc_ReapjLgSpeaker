# Mission: GTK4 Python frontend over the C++ core

## M1: Deliver `gtkVersion/` | status: completed

### T1.1: C ABI facade and build | status: completed
- [x] S1.1.1: Scaffold CMake project and link `ccxxVersion`
- [x] S1.1.2: Implement `native/xboom_ffi.h/.cpp`
- [x] S1.1.3: Build `libxboom_ffi.so` and check exported ABI

### T1.2: Python binding layer | status: completed
- [x] S1.2.1: `ffi.py` ctypes structs and loader
- [x] S1.2.2: `state.py`, `commands.py`, `client.py`, `config.py`
- [x] S1.2.3: Offline unit tests (ABI, codec, atlas, builders)

### T1.3: GTK4/libadwaita UI | status: completed
- [x] S1.3.1: Application window, sidebar, connection flow
- [x] S1.3.2: Overview, monitor, volume pages
- [x] S1.3.3: Lighting, equalizer, settings, command console, about

### T1.4: Documentation and verification | status: completed
- [x] S1.4.1: README, AGENTS, root AGENTS entry
- [x] S1.4.2: Build, Python tests, compileall, clang-format
- [x] S1.4.3: Fresh `ccxxVersion` ctest and report limits

## M2: Smart device discovery | status: completed

### T2.1: Original-app evidence | status: completed
- [x] S2.1.1: Record narrow reopening in `prototype/PLAN.md`
- [x] S2.1.2: Inspect bonded/discovered-device filters and auto-connect choice
- [x] S2.1.3: Export append-only Evidence bundle and update AGENTS

### T2.2: BlueZ discovery and selection | status: completed
- [x] S2.2.1: `xboom_gtk/devices.py` parsers, ranking and last-address preference
- [x] S2.2.2: Connection page combo, auto-refresh, user-initiated scan
- [x] S2.2.3: Preselect the recommended speaker and auto-fill the address

### T2.3: Verification | status: completed
- [x] S2.3.1: Offline tests for parsing/ranking/filtering
- [x] S2.3.2: Live read-only discovery found and preselected the PL7
- [x] S2.3.3: Document the deviation: no auto-connect and no automatic pairing

## Verification evidence

- Fresh GTK configure/build in `/tmp/opencode/gtk-build`:
  `libxboom_ffi.so` linked; 33 exported `xb_*` symbols; `clang-format` clean.
- `python3 -m unittest discover -s gtkVersion/tests -v`: 66 tests pass.
- `python3 -m compileall -q gtkVersion/xboom_gtk gtkVersion/tests`: clean.
- Fresh `ccxxVersion` CMake/Ninja build and `ctest`: 1/1 passed.
- Live read-only `bluetoothctl show/devices/info` discovery found
  `LG-PL7(D9)` at `54:15:89:22:C5:D9`, tagged connected/paired/trusted/SPP and
  recommended tier 0. The GUI preselected it and auto-filled the address.
- `gtkVersion/xboom-gtk` launched and mapped; no traceback.
- Hardware: no RFCOMM/SPP connection, no device write, no pairing, no active
  scan. The PL7 was already connected to the host at A2DP level when discovery
  ran; that is a host state, not an app action.

## M3: Release profile and simplified UI | status: completed

### T3.1: Build profiles | status: completed
- [x] S3.1.1: `gtkVersion/CMakePresets.json` with `debug`/`release` trees
- [x] S3.1.2: Release hardening (`-fstack-protector-strong`, RELRO/NOW) and LTO
- [x] S3.1.3: Build both profiles; legacy `build/` tree still configures

### T3.2: Profile plumbing | status: completed
- [x] S3.2.1: `xboom_gtk/profile.py`: `XB_PROFILE`, `XB_DEV`, `--release/--debug/--dev`
- [x] S3.2.2: Loader order, `--version`, missing-profile note
- [x] S3.2.3: Tests for flags, environment and candidate order

### T3.3: Release UI | status: completed
- [x] S3.3.1: Hide Monitor, Commands and raw surfaces in release
- [x] S3.3.2: Friendly values on Overview/Volume/Lighting/EQ/Settings/About
- [x] S3.3.3: Debug profile keeps all nine pages unchanged

### T3.4: Verification | status: completed
- [x] S3.4.1: 84 tests pass with `XB_PROFILE=release` and `=debug`
- [x] S3.4.2: Both builds link; 33 exported `xb_*` symbols; `BIND_NOW`
- [x] S3.4.3: GUI smoke launch in both profiles; README/AGENTS updated
