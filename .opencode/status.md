# Status

State: GTK frontend implemented, with smart device discovery, a release profile
and verified offline on 2026-10-31.

Delivered:

- `gtkVersion/native/xboom_ffi.{h,cpp}`: versioned C ABI, opaque client,
  background `SessionRunner`, bounded event queue, TX logging transport,
  firmware/factory-reset refusal.
- `gtkVersion/xboom_gtk/`: ctypes binding, payload builders, client wrapper,
  GTK4/libadwaita window and nine pages.
- `gtkVersion/xboom_gtk/devices.py`: BlueZ `bluetoothctl` discovery, parser,
  original-app target-name filter, ranking and last-address preference.
- Connection page: read-only discovery on first map, recommended speaker
  preselected and address auto-filled, user-initiated 8 s scan, manual address
  fallback. No pairing and no auto-connect.
- `gtkVersion/tests/`: 66 offline `unittest` cases.
- Narrow REA reopening recorded in `prototype/PLAN.md`; evidence bundle
  `prototype/evidence/rea-2026-10-31-device-selection.json`.

Checks actually run:

- Fresh CMake/Ninja build of `gtkVersion`.
- 66 Python tests pass; `compileall` clean.
- `clang-format --dry-run --Werror` clean.
- Fresh `ccxxVersion` build; `ctest` 1/1 passed.
- Read-only `bluetoothctl` discovery: PL7 found and recommended; GUI
  preselected `54:15:89:22:C5:D9`.
- Short GUI launch/map with no traceback.

Not run:

- Any RFCOMM/SPP connection, device write or GUI-driven hardware check.
- Active Bluetooth discovery (`Scan 8 s`); the command path is unit-tested but
  not exercised on hardware.
- Pairing; deliberately left to BlueZ.

Next action: none. Run `gtkVersion/xboom-gtk`; it reads BlueZ, preselects the
speaker, and connects only when Connect is pressed.

## Release profile (2026-10-31)

Added so the GTK app can run as a product build while the debug build stays
available:

- `gtkVersion/CMakePresets.json`: `debug` -> `build/debug`, `release` ->
  `build/release`. Release is `-O3 -DNDEBUG` plus `-fstack-protector-strong`,
  `-fstack-clash-protection`, `-Wl,-z,relro,-z,now` and LTO (checked with
  `check_ipo_supported`). The old in-place `build/` tree is untouched and still
  accepted by the loader.
- `gtkVersion/xboom_gtk/profile.py`: `XB_PROFILE=release|debug` (default
  release), `XB_DEV=1`, `xboom-gtk --release|--debug|--dev`; flags win over the
  environment. `XB_FFI_LIB` still overrides the path.
- Release UI: Connection, Overview, Volume, Lighting, Equalizer, Settings,
  About. Monitor and Commands are debug-only. Raw model/state bytes, counters,
  hex blocks, theme/preset ids, capability replies, the unresolved settings
  group and the ABI/atlas block are hidden in release; values use names.

Checks actually run (2026-10-31):

- `cmake --preset release` / `--build --preset release`: 11/11, LTO and
  hardening flags present in `compile_commands.json`; 161,656-byte
  `libxboom_ffi.so`, 33 exported `xb_*` symbols, `BIND_NOW` set.
- `cmake --preset debug` / `--build --preset debug`: 11/11; 1,729,752-byte
  library.
- `cmake --build build` (legacy Debug tree): still configures, no work.
- `python3 -m unittest discover -s tests`: 84 pass with
  `XB_PROFILE=release` and with `XB_PROFILE=debug`.
- `compileall` and `clang-format --dry-run --Werror`: clean.
- `./xboom-gtk --version`, `--debug --version`, `--dev --version`: report the
  expected profile and library path.
- `timeout 6 ./xboom-gtk --release` and `--debug`: both mapped without a
  traceback (only the pre-existing GDK portal `Inhibit` warning).

Not run: any SPP connection, device write, pairing or active scan from the new
UI. The release UI was not driven against the PL7.
