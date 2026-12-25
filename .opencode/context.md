# Context

Goal: add a GTK4/libadwaita Python frontend in `gtkVersion/` that consumes the
`ccxxVersion/` C++ core through a new C ABI loaded with ctypes.

Decisions already made with the user:

- C ABI + ctypes, facade and app in `gtkVersion/`; `ccxxVersion/` untouched.
- Core dashboard scope: connection, overview, monitor, volume, lighting theme/
  Jellybean/party, EQ presets, settings and sleep timer, atlas command console,
  about.
- No firmware transfer, factory reset, raw-byte send, telemetry or network.
- Hardware is not connected by the agent. Verification is offline.
- GTK 4.24 + libadwaita 1.10 + PyGObject 3.58 on Python 3.14 are installed.
- BlueZ headers/libs, CMake 4.4, Ninja 1.13 are present.

Protocol authority remains `prototype/` and `ccxxVersion/src/atlas.cpp`.
Python payload builders are byte-exact ports pinned by tests; the C++ atlas is
the only command table.

Delivered on 2026-10-31: `gtkVersion/` (C ABI + ctypes + GTK4/libadwaita),
66 offline tests, README and AGENTS. No speaker was connected over SPP.
A narrow REA reopening (2026-10-31) inspected the original app's device
filters, auto-connect choice and last-device preference; evidence is in
`prototype/evidence/rea-2026-10-31-device-selection.json`. The GTK app now
reads BlueZ devices, preselects the recommended speaker and auto-fills the
address; it never pairs or auto-connects. See `.opencode/status.md` for
checks actually run.

## Release profile decision (2026-10-31)

The user asked for a Release build of the GTK frontend while keeping Debug.
Scope chosen with the user: build profiles plus a simpler, user-facing release
UI (not packaging: no install rules, desktop entry or icon).

- Two CMake presets: `build/debug` and `build/release`.
- One resolver, `xboom_gtk/profile.py`; default `release`, with `--debug`,
  `--dev`, `XB_PROFILE` and `XB_DEV` overrides.
- Release is the product UI: no Monitor, Commands, raw bytes, counters,
  capability dumps or unresolved toggles. Debug keeps all nine pages.
- `window.dev` is the single flag pages check; tests cover both profiles.
