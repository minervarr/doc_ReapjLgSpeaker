# doc_LgSpeakerControl: documentation repository (split layout)

SPLIT LAYOUT. The original single repository (LG_DECOMP, remote reapj_lgSpeaker, submodule framework/xboom of
src_MatrixPlayer) was split into three independent sibling repositories without history. Old path -> new location:

- ccxxVersion/{CMakeLists.txt,cmake,include,src,platform,.clang-format,.gitignore},
  gtkVersion/{CMakeLists.txt,CMakePresets.json,native,xboom_gtk,xboom-gtk,.clang-format},
  prototype/{xboom*.py,xboom}, .gitignore  -> src_LgSpeakerControl/ (same relative paths)
- ccxxVersion/tests, ccxxVersion/examples, gtkVersion/tests, prototype/tests, and the two btsnoop captures that the
  tests read (prototype/evidence/capture-ui-session-2026-10-24.btsnoop, capture-ui-actions-2026-10-24.btsnoop)
  -> test_LgSpeakerControl/ (same relative paths)
- every .md/.tex, ccxxVersion/docs (incl. tracked LaTeX outputs), the rest of prototype/evidence/, .opencode/, this
  AGENTS.md -> doc_LgSpeakerControl/ (this repository, same relative paths)
- The commands below were written for the single tree; now run them from src_/test_: build and test everything with
  `cmake -S test_LgSpeakerControl -B build -G Ninja && cmake --build build && ctest --test-dir build`.
- Changes to the program sources: in src_ ccxxVersion/CMakeLists.txt the XBOOM_BUILD_TESTS / XBOOM_BUILD_EXAMPLES
  options and their targets (xboom_tests, xboom_linux_example) were removed; test_ defines them with the same names.
- The original had no LICENSE file; none was invented.
- Historical paths (/home/nerio, ../rea, ~/.config/opencode) inside the evidence records, ccxxVersion/docs/xboom-core.log
  and the notes below describe the author's machine at analysis time, not this split.

UPDATE 2026-12-26 (Minervarr refactor): src_linux_LgSpeakerControl no longer exists as a product. Its code is in
test_LgSpeakerControl/linux/ (native/, rfcomm/, CMakeLists.txt, tests/) and test_ builds src_LgSpeakerControl directly (no RLS_LINUX_DIR).
How to use the library and how to connect it to Linux: USAGE_AND_LINUX.tex. Boundary of the essential repo: src_LgSpeakerControl/ESSENCE.tex.

Rules: always use `git_wrapper` instead of plain `git`; documentation is written in .tex files.

---- original AGENTS.md follows ----

# LG_DECOMP — project statement

Status: **decompilation closed 2026-10-31** · Python and C++ suites green ·
GTK frontend added 2026-10-31.

Read this file first. It is the entry point for every agent in this tree. The
documents listed under "Read order" are authoritative for their own subjects.

## What this project is

Static analysis of the LG XBOOM Android app (`com.lge.media.lgxboom` 1.12.41)
plus a clean-room client for the speaker's Bluetooth SPP protocol.

| Path | Role |
|---|---|
| `prototype/` | Python 3 client (`xboom`, `xboom_cli.py`, menu), 99-row protocol atlas, btsnoop decoder, tests. **Protocol authority.** |
| `ccxxVersion/` | Reusable C++17 core: frame codec, 99-row atlas, passive session state machine, Linux/BlueZ RFCOMM transport. Library only, no CLI. |
| `gtkVersion/` | GTK 4/libadwaita Python frontend over `ccxxVersion` through a C ABI and ctypes. This is the only tree allowed to depend on PyGObject. |
| `prototype/evidence/` | 78 append-only observation files in the original repository; here are all of them except the two HCI captures (`.btsnoop`), which live in test_LgSpeakerControl/prototype/evidence/ because its tests read them. |
| `prototype/work/` | Unmodified XAPK members and frozen JADX output. Read-only target data. |
| `prototype/work/apktool/` | Decoded resources and manifest (apktool 3.0.3, `--no-src`); dex copied, not decoded. |
| `prototype/UI.md` | App UI map: activities, 87 destinations, layouts, flows and presentation. |
| `.tools/` | Pinned toolchain: Node 24.18.0, JADX headless MCP 0.7.1 jar, jadx-cli 1.5.1, dex/capture helpers. |
| `../rea/` | REA 6.7.0 checkout used for the analysis; its MCP server is registered in OpenCode. |

## Target

| Item | Value |
|---|---|
| Bundle | `prototype/lg.xapk`, XAPK v2, SHA-256 `78c8fefd845ff4e1b040d72100fd13a68a5f1c746e1c22e1a7335a4358b0037c` |
| App | `com.lge.media.lgxboom` 1.12.41 (versionCode 11241), min/target SDK 23/36 |
| Base APK analysed | `prototype/work/com.lge.media.lgxboom.apk`, SHA-256 `0b600ac5eafebc260dfd92b80ae0391b1fa72ed7ff3a5f53f5bfee80bb8f573d` |
| Speaker | LG-PL7 `54:15:89:22:C5:D9`, firmware reported 0.10.5 at capture |

## Current state (verified 2026-10-31)

- Python: 180 `unittest` tests pass; `py_compile` clean.
- UI resources decoded 2026-10-31 (apktool 3.0.3, `--no-src`): 437 base
  layouts plus 32 landscape layouts; see `prototype/UI.md`.
- C++: fresh CMake/Ninja build, `ctest` 1/1 pass. The in-tree `build*/`
  caches were created before this directory moved and refuse to reconfigure;
  use a new build directory (see Commands).
- Hardware-verified on the PL7: volume write and readback, EQ preset select,
  settings `0x06`/`0x2D`, LED theme selection, Jellybean colour/beat and the
  party beat/flicker frame (echo). Sleep-timer writes are accepted silently,
  effect unverified. Host media control is verified through MPRIS.
- Not verified: visible lighting result, mood, brightness, party strobe,
  candle, karaoke, one-touch, USB channel `0x41`, firmware upload.
- GTK frontend: Debug and Release builds of `libxboom_ffi.so` via
  `CMakePresets.json`; 84 offline Python tests pass in both profiles. The
  default `release` profile is an optimised library with a simplified UI (no
  monitor, atlas console or raw blocks); `--debug`/`--dev` restore the
  developer surfaces. Read-only BlueZ discovery found and preselected the PL7
  (`LG-PL7(D9)`, `54:15:89:22:C5:D9`) without connecting. The GUI was launched
  without an SPP connection; active scanning and GUI-driven hardware tests were
  not performed. See `gtkVersion/README.md`.

## Decompilation is closed

The APK was decompiled for the device-control protocol only, and that work is
finished. One narrow exception is recorded: on 2026-10-31 apktool decoded the
resources with `--no-src` to produce `prototype/UI.md`; no code was decoded. Do
not run JADX, REA, apktool or baksmali against `lg.xapk` or the base APK again
beyond that decoded resource tree. `prototype/work/jadx/` is frozen output;
`prototype/evidence/` (this folder plus the two captures in test_LgSpeakerControl) is the complete evidence set. Reopening requires an
explicit decision from the user, recorded in `prototype/PLAN.md`. One narrow
reopening is recorded there: device discovery/selection for the GTK frontend
(2026-10-31), limited to the original app's bonded/discovered-device filters,
auto-connect choice and last-device preference.

Accepted unknowns — document them, do not reopen them:

- Inbound handlers `g6.l.D/E/F` are only partly mapped.
- `g6.l.J` model learning (`k6.a.da()`) is not decompiled.
- Five settings toggles have getters but no UI labels: `0x07`, `0x1D`,
  `0x33`, `0x36`, `0x4B`.
- The 101-byte and 16-byte capability blobs (`00/06`, `00/08`) and the
  38-byte EQ block (`0x67`) are captured but not field-mapped.
- `libsupport.so` is unanalysed; see the scope boundary.
- Signature identity is self-consistent, not authenticated against a known LG
  key. Exported receivers were judged from the manifest only.

## Scope boundary — offline first, no telemetry

Locked. The project consumes the device-control surface only.

Permanently excluded: telemetry, analytics, crash reporting, advertising,
accounts, cloud sync and every LG service endpoint. That covers Firebase
Analytics/Messaging, Google Ads, `gscs.lge.com`, `acdnus.lge.com`,
`lgalamp.com`, `kr.m.lgaccount.com`, the multipart log upload
(`appUniqueId`, `empMbrId`, `macAddress`) and `libsupport.so` /
`getDecrypted`. Their static traces stay in `prototype/REPORT.md` as
observations; no endpoint behaviour, key material, identifiers or payloads may
be recovered.

Where the official app offers a feature only through an online service, use the
offline equivalent or omit the feature: firmware from a local file only (no
CDN), sound presets from the shipped assets, host media through MPRIS/PipeWire,
no account, no cloud playlist.

## Rules

- Evidence levels stay separate: observed (device or capture), derived
  (computed from observed bytes), inferred (static reconstruction). Never
  promote one to another.
- `prototype/evidence/` is append-only. A corrected claim gets a new record.
  Never edit, delete, repack or re-sign the XAPK, the APKs or the captures.
- Static only unless a speaker is attached. No APK execution, no Frida, no
  instrumentation. State which checks ran and which did not.
- Firmware transfer and factory/reset never run on hardware without explicit
  per-run approval. Firmware update can brick the speaker.
- Python is stdlib-only in `prototype/`, no pip dependencies. `gtkVersion/` is
  the deliberate exception: PyGObject/GTK4/libadwaita are system packages, not
  pip, and no other tree may import them. C++ is standard library plus optional
  BlueZ; no Python, CLI or JSON dependencies in the core.
- Do not add telemetry, network calls or phone-home behaviour to the client.

## Read order

1. `prototype/REPORT.md` — findings, limits, evidence index.
2. `prototype/PROTOCOL.md` — wire format and claim ledger.
3. `prototype/UI.md` — activities, navigation, screen catalog, presentation.
4. `prototype/PLAN.md` — decisions, milestones, closed unknowns.
5. `prototype/AGENTS.md` — tool layout and working rules.
6. `ccxxVersion/AGENTS.md` and `ccxxVersion/docs/` — C++ port.
7. `gtkVersion/README.md` and `gtkVersion/AGENTS.md` — GTK frontend, C ABI and
   its safety rules.

## Commands

Python, hardware-free:

```sh
cd prototype
python3 -m unittest discover -s tests -v
python3 -m py_compile xboom*.py
./xboom --dry-run volume 15
```

C++, using a fresh build directory because the in-tree caches predate the move:

```sh
cd ccxxVersion
cmake -S . -B build/linux_debug -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build/linux_debug
ctest --test-dir build/linux_debug --output-on-failure
```

GTK frontend, hardware-free:

```sh
cd gtkVersion
cmake --preset debug   && cmake --build --preset debug
cmake --preset release && cmake --build --preset release
python3 -m unittest discover -s tests -v
XB_PROFILE=debug python3 -m unittest discover -s tests -v
./xboom-gtk --version
./xboom-gtk            # release profile: simple UI
./xboom-gtk --dev      # release build with the developer pages
./xboom-gtk --debug    # debug build and developer pages
```

The GUI is a manual tool. Starting it does not connect until the Connect button
is used; no hardware checks are part of the default test suite. `--release`
builds nothing by itself: it only selects the library tree the loader prefers.

REA, only if analysis is explicitly reopened:

```sh
cd LG_DECOMP
. ./.tools/env.sh
cd prototype
node ../../rea/scripts/rea.mjs inspect-android-method \
  work/com.lge.media.lgxboom.apk g6.l D
```

The returned Evidence envelope is the only thing that may be saved under
`prototype/evidence/`, and only for an approved reopening.

The MCP server in `~/.config/opencode/opencode.json` uses the same JADX jar and
JDK; it was verified against this APK on 2026-10-31 (6464 classes). Readiness is
not permission to reopen accepted unknowns.
