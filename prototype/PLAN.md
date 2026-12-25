# LG XBOOM CLI — working plan

Status: decompilation closed 2026-10-31 · client work paused · decided
2026-10-24 · Linux first, capture-driven.

This file records the scope, the locked decisions and the milestone order so the
work does not drift. REPORT.md stays the narrative, PROTOCOL.md stays the claim
ledger; this file is the build plan.

## Goal

One user-friendly CLI that controls the speaker with the same command space the
official app uses, on Linux, with every claim either observed on hardware or
explicitly marked as static inference.

## Locked decisions

| # | Decision | Rationale |
|---|---|---|
| 1 | **Linux Python CLI first.** Android is deferred, not cancelled. | The protocol is still moving; Python is the fast RE/iteration harness. |
| 2 | **Python first, C port later** for the Android `NativeActivity` app. | Port a frozen byte format, not a moving target. Golden vectors from the Python engine become the port's conformance suite. |
| 3 | **Capture-driven.** btsnoop parsing and one-feature captures are milestone 0. | Turns inference into observation and closes the inbound map (`g6.l.D/E/F`), which static analysis cannot do cheaply. |
| 4 | **Firmware upload: yes, guarded.** Local file only, behind an explicit unlock. No CDN auto-download. | Only command family that can brick the speaker; still useful for recovery and cross-model work. |
| 5 | **Cloud: documentation only.** No credential extraction, no `lgalamp.com` login. | Adds no device control; crosses into vendor credential extraction. The Java crypto scheme is already documented in REPORT.md. |
| 6 | **BLE, AVRCP: deferred.** SPP carries every device setting. | BLE is seamless-playback plumbing; AVRCP duplicates phone audio ownership. |
| 7 | **One CLI, one command table.** `xboom` subcommands + `xboom menu`; `xboomctl.py` becomes a thin alias. | The two current tools already disagree on defaults (`vol-max` 30 vs 100, state `0x1E` vs `0x28`). |
| 8 | **Stdlib only** for the Linux tool. BLE, if ever added, is an optional extra. | Keeps the tool installable anywhere Python runs. |
| 9 | **Decompilation closed 2026-10-31.** No further APK/JADX/REA analysis; accepted unknowns stay unknown. Telemetry, cloud, account and advertising paths are permanently excluded; online-only features use an offline equivalent or are omitted. | The device-control surface is mapped; further RE would not change the client. |
| 10 | **UI resource extraction reopened 2026-10-31 (narrow).** apktool `--no-src` decodes `res/` and the manifest to document screens, layouts and presentation in `UI.md`. Code decompilation stays closed; telemetry/cloud stay excluded. | The UI map needs resource XML and labels, not new code analysis. |

## Scope

In scope on Linux:

- Full outbound SPP atlas: every command byte the app sends, with payload
  schemas, enums and source provenance.
- Inbound decoding: device state block, query reply, feature flags, poll
  replies, so `status` shows real state instead of counters.
- Session: connect/probe, keepalive, App Connect ack, capability learning,
  reconnect, structured event log.
- CLI: subcommands for every feature family, `menu` mode, `--json`,
  `--dry-run`, safety tiers.
- Host transport: `play`/`pause`/`stop` through MPRIS/PipeWire (`playerctl`);
  raw SPP display frames remain available through `send`/`raw`.
- Firmware: version info and guarded local-file upload.
- Capture: btsnoop analysis and atlas diffing.

Out of scope:

- Cloud / account / telemetry / analytics / advertising endpoints —
  permanently excluded, not deferred.
- Further APK decompilation — closed 2026-10-31. Accepted unknowns are listed
  below and in `AGENTS.md`.
- BLE and AVRCP (deferred; see decisions 6).
- Android app and C engine (deferred until the atlas is frozen; see decision 2).
- UI-only app surfaces (playlist management, notification listener, the touch
  lighting editor, dot-animation canvas) except as numeric command arguments.

## Milestones

### M0 — Capture tooling
- [x] `xboom_capture.py`: btsnoop → H4 → L2CAP → RFCOMM → AT frames.
- [x] Tolerant resync: bad checksum drops the candidate, never the stream.
- [x] `analyze FILE` text and `--json`; per-direction summary.
- [x] Tests on a synthetic btsnoop (split frames, noise, bad checksum).
- Gate: recovers the known PL7 frames exactly and opens no socket. **Passed:**
  9 capture tests + 18 codec tests, synthetic ACL/L2CAP/RFCOMM reassembly.
- Captured 2026-10-24: `evidence/capture-ui-*.btsnoop` confirmed the parser
  against phone logs and seeded M2.

### M1 — Command atlas
- [x] Enumerate senders: `T(major, cmd, len, payload)` literals, wrapper
      methods, DEX call sites for dynamic frames. 223 literal call sites, 33
      distinct command bytes, plus the settings and USB channels.
- [x] Fill the known gaps: `0x15`, `0x3E`, `0x48`, `0x2A`, `0x1F`, `0x63`,
      `0x64`, `0x71` (and `0x10`/`0x11`/`0x0F`/`0x12`). `0x83` turned out to be
      a **major**, not a command; the earlier note was a misreading.
- [x] Recover enums: `e6.a`, `a6.u`, `a6.q`, `a6.p`, `a6.t`, `a6.v`, `a6.w`,
      `b6.a`, `b6.c`, `c6.c$a..g`, `a.EnumC0150a`.
- [x] `xboom_atlas.py` with 99 rows; `./xboom_atlas.py --json` is the generated
      snapshot (not written into `evidence/`, which is reserved for REA records).
- [x] Rewrite the PROTOCOL.md command table by channel; evidence level per row.
- Gate: every row has a call site or a captured frame. **Passed for static
  rows;** capture confirmation is M2.
- Closed 2026-10-31 (accepted unknown): five settings toggles have a getter but
  no resolved UI label (`0x07` `o6()`, `0x1D` `j6()`, `0x33` `k7()`,
  `0x36` `R6()`, `0x4B` `a7()`). They stay labelled unresolved; no further
  decompilation will name them.

### M2 — Inbound decoder
- [x] Real captures obtained and parsed (`evidence/capture-ui-*.btsnoop`).
- [x] Observed state block (`0x03`), query reply (`0x16`), EQ block (`0x67`),
      lighting (`0x49`), dual-play (`0x48`) and device info (`0x0C/0x01`).
- [x] `status --full` reads firmware, state/volume, EQ block, dual-play and
      lighting; all frames are queries only.
- Closed 2026-10-31 (accepted unknowns): the ambiguous part of `g6.l.D`, the
  101/16-byte capability blobs (`00/06`, `00/08`), and typed decoders for the
  38-byte EQ block and the lighting blocks.
- Closed 2026-10-31 (accepted unknown): `g6.l.J` (model learning) remains a
  skipped method.
- Gate: replaying a capture reproduces the app's state transitions. **Partial:**
  the read forms are observed; field meanings are not all mapped.

### M3 — Session layer
- [x] `xboom_session.py`: connect/probe, keepalive, App Connect ack (quiet),
      capability learning, counters, event history, reconnect.
- Gate: no sockets on import; volume/learn/ack covered by 13 unit tests.
- Remaining: reconnect is implemented but not exercised on hardware.

### M4 — Unified CLI
- [x] `xboom` launcher; `xboom_cli.py` one-shot CLI.
- [x] BlueZ device list/ranking (`xboom_devices.py`): connected+SPP+LG first,
      MAC/name resolution, `XBOOM_ADDR`, last-device cache, prompt on ambiguity.
- [x] One-shot commands: `devices`, `status`, `query`, `volume`, `play`,
      `pause`, `stop` (host media via MPRIS), `eq`, `dj`, `lighting`, `dot`,
      `woofer`, `sound`, `one-touch`, `sleep`, `dual-play`, `karaoke`,
      `ultragear`, `preset`, `firmware info`, `send`, `raw`, `decode`,
      `capture`, `monitor`.
- [x] `--json`, `--dry-run`, `--vol-max`, `--model`, `--state`, `--wait`,
      safety refusals, per-action `tx` frame. Transport is host-media only;
      raw SPP display frames use `send`/`raw`.
- [x] Menu and CLI share `xboom_session.Session`.
- [x] Interactive picker: omitted commands, sub-actions and required values use
      numbered menus; prompts happen before connecting. Non-TTY and `--json`
      calls keep strict argparse errors for scripts.
- Gate: dry-run matrix (34 invocations), payload byte tests, JSON tests,
      safety tests, interactive-picker tests. 180 tests total.
- Remaining: `xboomctl.py` is still the legacy implementation (kept working,
  not aliased); the menu's experimental submenu has not yet been rebuilt on
  the atlas; `help`/completion are argparse-driven, not atlas-generated yet.

### M5 — Firmware
- [ ] `xboom firmware info` (0x16, already works).
- [ ] `xboom firmware install FILE` behind `--allow-firmware` plus per-run
      confirmation; chunk/ack progress; no CDN download.
- Gate: dry-run prints exact first/last chunks; never run on hardware without
  explicit approval.

### M6 — Hardware sweep and docs
- [x] Volume write + readback, `volume up`, EQ preset select/restore, settings
      `0x06`/`0x2D` read/write on the PL7.
- [x] Sleep timer frames sent (255 then 0); accepted silently, effect unverified.
- [x] LED theme selection (`0x49 [0, 16]` → `07/49 [00 10]`), authoritative
      theme list (`0x49 [02]` → `02 10 13 14 1a 00`), Jellybean colour list
      (`0x49 [05]` → `05 1a 06 14..19`) and Jellybean colour write
      (`0x49 [7, 0, 0, 22]` → echo), Jellybean beat/speed
      (`0x49 [7, 2, 1, 22]` → echo) and the party beat/flicker frame
      (`0x49 [3, 1]` → echo). Mood probe (`0x69 [0]/[2]`) is silent.
- [x] Transport is not an SPP control: with Firefox playing to the PL7 over
      A2DP, `07/0A`, `07/0B` and `07/0C` left the source playing. Host
      `play`/`pause`/`stop` through MPRIS was verified (`playerctl` Playing ↔
      Paused); the `07/0B` display frame is available only through raw `send`,
      and `07/0C` is never sent outbound.
- [ ] Lighting visible result, mood/colour/brightness, party strobe, candle,
      karaoke and one-touch on hardware.
- [ ] USB low-level transport (`0x41/0x0B` pause) is static and unverified;
      do not expose it until a USB source is available for a hardware test.
- [ ] Promote remaining rows to `observed`; update REPORT.md limits.
- Gate: every advertised action is observed or labelled static inference.

## Deferred work (do not lose)

- **C core + Android `NativeActivity` app.** Plan: extract a C99 core from the
  frozen Python engine (frame codec, atlas, session), link it into a
  `NativeActivity` app; Bluetooth via JNI (`BluetoothAdapter`/`BluetoothSocket`,
  `BluetoothGatt`), permissions via `Activity.requestPermissions`
  (`BLUETOOTH_CONNECT`/`BLUETOOTH_SCAN` on Android 12+). Python CLI calls the
  same core through `ctypes`, so there is one implementation.
- **BLE on Linux.** Optional extra (`bleak`) or shell-out to BlueZ. Secondary
  channel only: seamless playback plus string commands.
- **AVRCP/media control.** Host playback is handled through MPRIS/PipeWire;
  phone playback belongs to the phone. AVRCP as a Bluetooth profile remains
  deferred.
- **Cloud scheme — closed 2026-10-31.** Documented in REPORT.md; key material
  lives in `libsupport.so` and stays unanalysed. No login, no credential
  extraction, no further analysis.

## Closed unknowns (accepted 2026-10-31)

Decompilation is closed. These gaps are recorded so they are not rediscovered
as work in progress; each stays unknown unless the user explicitly reopens the
analysis.

| Gap | State |
|---|---|
| `g6.l.D/E/F` inbound handlers | partly mapped; inbound command map is incomplete |
| `g6.l.J` model learning (`k6.a.da()`) | not decompiled |
| Settings toggles `0x07`, `0x1D`, `0x33`, `0x36`, `0x4B` | getters exist, labels unresolved |
| Capability blobs `00/06` (101 B), `00/08` (16 B) | captured, not decoded |
| EQ block `0x67` (38 B) | captured, fields unmapped |
| `libsupport.so`, `getDecrypted` | excluded with telemetry/cloud |
| Signature authenticity, exported receivers | self-consistent only; reachability untested |

USB `0x41` and the firmware `0x0E` chunk protocol remain client work (M5/M6),
not decompilation.

## Narrow reopenings

| Date | Scope | Decision | Evidence |
|---|---|---|---|
| 2026-10-31 | Device discovery and selection only | User explicitly requested a REA inspection of how the original app lists, filters and selects Bluetooth devices, to replace manual MAC entry in the GTK frontend. No telemetry, cloud, account, crypto or other subsystem was reopened. Static decompilation only; the APK was not executed. | `evidence/rea-2026-10-31-device-selection.json`, SHA-256 `37ac9fdf07afaf8e2cab1624b774b361ac783b5658b552383e9a7469f011c313` |

Key Evidence IDs used by the GTK device picker:

- `ev_6efc64024d095ebbd05726b0a5a4aa3537440f55a24cf78b415b54940235d498`
  — `y7.f0.y()`: bonded devices filtered by name prefix.
- `ev_2e90fa4c9846462710bc2dbad5affdb204fe5060b9ea6a2ee45f11dcd0283b0e`
  — `y7.f0.a.onReceive()`: discovery results filtered the same way.
- `ev_b2ddc932b41752ebd9c4a4f217e1f2b813afbdfc1f1d944d41da4d1e633b7a05`
  — `BTControllerService.X(boolean)`: auto-connect choice and last-address
  preference among multiple eligible devices.
- `ev_8be45d0c08406488231df77a9a48452b0fb57d8fe399a6ce60fd5ef00cff9a2f`
  — `a8.i.postProcessBtControllerServiceConnected()`: auto-connect call.
- `ev_57759798466730cc94053932d59d54b331deaee589e605048493ed6454faafcf`
  — `BTControllerService.U0()`: `last_deviceaddress` presence.

## Capture procedure (only under a reopened analysis)

1. Phone: enable Developer options → **Bluetooth HCI snoop log**.
2. Toggle Bluetooth off/on for a fresh log; connect the speaker to the phone.
3. Force-stop the LG app; no other SPP client (the speaker allows one).
4. **One feature per capture**; note the action order.
5. Pull: rooted/userdebug `adb pull /data/misc/bluetooth/logs/btsnoop_hci.log`,
   otherwise `adb bugreport bug.zip` → `FS/data/misc/bluetooth/logs/`.
6. Store as `evidence/capture-<feature>-<date>.btsnoop`; hash it; never edit it.

## Verification gates

After every milestone:

```bash
python3 -m unittest discover -s tests -v
python3 -m py_compile xboom*.py
printf '0\n' | ./xboom.py --dry-run
./xboomctl.py --dry-run --addr AA:BB:CC:DD:EE:FF volume 30
```

Plus, for capture work: synthetic btsnoop tests and a replay of a real capture
whose frames are already known from PROTOCOL.md.

Rules that hold throughout: import opens no sockets; every initiated frame is
printed before it leaves; observed vs inferred never blended; no firmware or
reset on hardware without explicit approval.

## Progress log

| Date | Change | Evidence |
|---|---|---|
| 2026-10-24 | M0: btsnoop parser (`xboom_capture.py`), 9 tests, synthetic H4/L2CAP/RFCOMM. | `tests/test_xboom_capture.py` |
| 2026-10-24 | M1: 80-row atlas covering device / settings (0x0D) / USB (0x41) / controller (0x00) / firmware (0x0E) channels. | `xboom_atlas.py`, `work/jadx/sources` call sites |
| 2026-10-24 | Corrected model-byte claim: `y1()` default 7, `oa()` is DJ-pad id, `da()` is the model setter (`g6.l.J`). | `k6/a.java:832,3521,4453`; DEX `Lk6/a;->da(` |
| 2026-10-24 | Corrected `0x2B`: DJ-pad toggle, not EQ. | `n6/r0.java:33-44`, log tag `DJ_PAD` |
| 2026-10-24 | Corrected `0x65`: no outbound call site; removed from the outbound table. | DEX/source scan |
| 2026-10-24 | Found channel split: sleep timer and one-touch are hardcoded to major **0x0D**, not device. Fixed atlas, CLI, menu and `xboomctl`. | `BTControllerService.java:954,1376-1385` |
| 2026-10-24 | Added karaoke (`0x4E/0x51/0x57/0x58/0x59/0x79`), healing colour (`0x47`), 10 settings toggles, 4 enum settings, DJ cue/jog/params/toggle. | `y6/d.java`, `s9/y0.java`, `n6/f0.java` |
| 2026-10-24 | M3: `xboom_session.py`; menu and CLI share one session. | 13 session tests |
| 2026-10-24 | M4 core: `xboom_cli.py` + `xboom` launcher, JSON, dry-run, safety refusals. | 26 CLI tests, dry-run matrix |
| 2026-10-24 | Captured the app handshake and UI actions over adb; parser supports Android's 24-byte GD records; 95 frames decoded. | `evidence/capture-ui-*.btsnoop` |
| 2026-10-24 | Hardware-verified volume write/readback, `volume up`, EQ presets `0x02`/`0x91`, settings `0x06`/`0x2D`. | PL7, RFCOMM ch 1 |
| 2026-10-24 | Fixed the App Connect ack loop (104 acks in 1.5 s); one ack per 5 s. | hardware session |
| 2026-10-24 | Volume readback replaces the write-only assumption: `07/02` echo and `07/03` block byte `[3]`. | hardware 15→16→15 |
| 2026-10-24 | `status --full` reads firmware/state/EQ/dual-play/lighting; 0x1F was removed from the read set because it selects. | hardware |
| 2026-10-24 | App reopened into a battery-optimization permission screen after a back key; no further UI automation performed. | adb |
| 2026-10-24 | Device selection: BlueZ table, auto-pick, `--addr NAME`, cache; auto-select verified against the PL7. | `xboom devices`, 21 device tests |
| 2026-10-24 | 105 tests green (`unittest`), `py_compile` clean. | test run |
| 2026-10-24 | Interactive CLI picker: numbered command/action/value menus, raw-byte fallback where the protocol allows it, prompts before connect; scripts and `--json` stay strict. | `xboom_cli.py`, 17 interactive tests |
| 2026-10-24 | Fixed the `--state` dest collision: command `state` positionals no longer overwrite the volume state byte passed to `Session` and JSON. | regression tests |
| 2026-10-24 | 124 tests green (`unittest`), `py_compile` clean. | test run |
| 2026-10-25 | Fixed lighting: theme IDs `0/16..26` for `0x49`, mood `0..4` for `0x69`, and `0x6D/0x6E/0x73` now address a mood instead of the old `--zone` default 0. Added `lighting theme|mood`, colour slot, optional brightness. | `a7/i.java:73`, `z6/b.java:135`, `l7/h3.java:3206,3237`, PL7 echo `07/49 [00 10]` |
| 2026-10-25 | Added `lighting my-style <colour>` as a static path, then found the PL7 does not advertise theme 23. Kept the command conditional; the PL7 must use `lighting jellybean`. | `g6/l.java:1515-1595`, `a7/i.java:31-45`; PL7 `07/49 [02]` |
| 2026-10-25 | Made lighting capability-aware: query `0x49 [02]/[05]` and `0x69 [0]/[2]`; accept only advertised themes; add `lighting jellybean` and `lighting supported`; refuse mood/My Style/colour on silence. | PL7: themes `0/16/19/20/26`, jellybean `20..25`, no mood reply; `b7/h.java`, `g6/l.java` |
| 2026-10-25 | Interactive lighting now opens one session before the action menu, lists the advertised themes directly in the app order, marks the current theme, reuses the session, and filters colours. Added Jellybean speed/BEAT LIGHTING prompts with current values as defaults, `0x49 [7]` state query, decoded reply labels, and the party/water/forest `0x49 [3,on]` beat/flicker frame. | live PL7 menu: Party/Water/Forest/Jellybean(current)/Off/supported; current jellybean fast+beat on+sour lemon; party beat/flicker echo `07/49 [03 16]` |
| 2026-10-25 | Corrected transport direction: removed the fake outbound `0x0C` stop, relabelled inbound `0x0A/0x0B/0x0C` as speaker requests, and added `xboom_media.py` for host playback through MPRIS/PipeWire. `play`/`pause`/`stop` now use the host player only; raw display frames stay in `send`/`raw`. | `evidence/source-g6.l-D.smali`, `PlaybackService.java:821,928`; Firefox Playing→Paused on the PL7 |
| 2026-10-25 | 180 tests green (`unittest`), `py_compile` clean. | test run |
| 2026-10-31 | Decompilation closed. Evidence frozen at 78 files (68 REA records); 180 Python tests and 1/1 C++ CTest verified; telemetry/cloud excluded permanently. | `AGENTS.md`, this file |
| 2026-10-31 | UI map: apktool 3.0.3 `--no-src` decoded 437 base + 32 landscape layouts; `UI.md` documents activities, 87 destinations, flows and presentation. Code decompilation and telemetry stay closed. | `work/apktool/`, `UI.md` |
| 2026-10-31 | Narrow reopening for the GTK frontend: original app's bonded/discovered-device name filters, auto-connect choice and last-address preference. GTK now preselects the recommended BlueZ device and auto-fills the address; it never auto-connects or pairs. | `evidence/rea-2026-10-31-device-selection.json`, SHA-256 `37ac9fdf07afaf8e2cab1624b774b361ac783b5658b552383e9a7469f011c313`; `../gtkVersion/xboom_gtk/devices.py` |

Pending work (not decompilation): hardware sweep (M6) and firmware upload (M5).
The analysis itself is closed; see Closed unknowns.
