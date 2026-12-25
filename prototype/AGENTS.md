# LG_DECOMP — LG XBOOM analysis workspace

Single-target reverse-engineering directory: static analysis of the LG XBOOM
Android app, plus a Python client for the speaker's Bluetooth SPP protocol.
This is not a git repository; the files here are the deliverable.

> **Decompilation closed 2026-10-31.** The analysis in this tree is final and
> the project entry point is `../AGENTS.md`. Do not run new APK/JADX/REA
> analysis, and do not analyse telemetry, cloud or account paths. Accepted gaps
> are listed under "Accepted gaps and limits" and in PLAN.md. The 2026-10-31
> apktool `--no-src` resource decode (`work/apktool/`, `UI.md`) is the only
> approved exception; no code was decoded.
>
> One narrow reopening is recorded in PLAN.md: device discovery/selection for
> the GTK frontend (2026-10-31), limited to the original app's device filters,
> auto-connect choice and last-device preference. Its evidence is
> `evidence/rea-2026-10-31-device-selection.json`. No other analysis reopens.

Read in this order: **REPORT.md** (findings and limits), **PROTOCOL.md** (wire
format and claim provenance), **UI.md** (screens, flows and presentation),
**PLAN.md** (current build plan and locked decisions), then this file (how to
work here).

REA is kept for reproducing existing records only; new analysis is closed,
except for the narrow device-selection reopening recorded in PLAN.md. This
file records target-specific facts and rules; it does not replace REA's
workflow.

## Target identity

| Item | Value |
|---|---|
| Bundle | `lg.xapk` (XAPK v2), SHA-256 `78c8fefd845ff4e1b040d72100fd13a68a5f1c746e1c22e1a7335a4358b0037c` |
| App | `com.lge.media.lgxboom` 1.12.41 (versionCode 11241) |
| Base APK analysed | `work/com.lge.media.lgxboom.apk`, SHA-256 `0b600ac5eafebc260dfd92b80ae0391b1fa72ed7ff3a5f53f5bfee80bb8f573d` |
| Toolchain | REA 6.7.0, JADX headless 0.7.1 (`6e5eacf5…73ff75`), JDK 17.0.20.1 |
| Speaker used for runtime findings | LG-PL7 `54:15:89:22:C5:D9`, firmware reported 0.10.5 at capture (later sessions reported 0.10.4/0.10.3) |

## Layout and regenerability

| Path | Kind | Rule |
|---|---|---|
| `lg.xapk`, `work/*.apk` | caller-supplied target artifacts | Never modify, repack or re-sign. Treat as read-only evidence. |
| `evidence/*.json` | REA results, one file per call | Append-only. Never edit or rewrite a record; a corrected claim gets a new record. |
| `evidence/AndroidManifest.xml`, `signatures.txt`, `*.smali`, `source-*.java` | raw observations | Keep as captured; do not reformat. |
| `work/jadx/` | bulk decompilation output (jadx-cli 1.5.1) | Frozen and regenerable, possibly incomplete (`jadx-full.log`: 6 errors). Do not regenerate or edit; decisive classes/methods were verified with REA. |
| `work/apktool/` | decoded resources (apktool 3.0.3, `--no-src`) | Derived and frozen; source for `UI.md`. Dex copied, not decoded; do not add smali. |
| `.tools/` (at `LG_DECOMP/.tools/`) | pinned local toolchain (Node 24.18.0, JADX MCP jar, jadx-cli 1.5.1) | Do not upgrade or replace. `env.sh` uses `$PWD`, so source it from `LG_DECOMP/`, not from this directory. |
| `REPORT.md`, `PROTOCOL.md` | analysis deliverable | Frozen. Update only under a reopened analysis with new evidence; keep limits explicit. |
| `PLAN.md` | build plan, locked decisions, milestone status | Update when scope or decisions change; keep deferred work and closed unknowns listed. |
| `xboom` | single entry point | Dispatches to the one-shot CLI or the menu; keep it working. |
| `xboom*.py`, `tests/` | the client tools | Stdlib-only; see the tool rules below. |

`work/jadx/` is derived from the target. Do not hand-edit it and do not treat a
missing class there as proof that the class does not exist.

## Evidence authority

Three levels are used throughout and must never be blended:

- **Observed** — produced by running the app/device or reading bytes from it.
  In this workspace that means the PL7 findings in PROTOCOL.md and the REA
  records in `evidence/`.
- **Derived** — computed from observed bytes (checksums, decoded frames,
  signature verification results).
- **Inferred** — static reconstruction from code: command names, payload
  shapes, reachability. The PROTOCOL.md command table is mostly inferred.

Rules:

- A claim about protocol behaviour names the class/method or the capture it
  came from, the way PROTOCOL.md does. "The app does X" without a call site is
  not acceptable.
- Do not promote an inference to a fact because the payload "looks right".
  Confirm with a device capture or a call site with constants resolved.
- Static only unless a real speaker is attached. Say explicitly which checks
  ran and which did not.
- Never claim the extracted `getDecrypted` plaintext is known; it is not. Do not
  publish credentials even if you recover them later.

## Reproduce the analysis (closed)

The analysis is closed; these commands exist to reproduce existing records, not
to start new work. Do not add records to `evidence/` without an approved,
explicitly reopened analysis.

```bash
cd /home/nerio/code/thirdparty/REA_prjecs/LG_DECOMP
. ./.tools/env.sh                     # node 24.18.0 + REA_JADX_MCP_JAR
cd prototype
sha256sum lg.xapk work/com.lge.media.lgxboom.apk   # must match the table above

# REA 6.7.0 (npx release, or ../rea/scripts/rea.mjs), one APK operation per call
npx rea-agents@6.7.0 inspect-android-package work/com.lge.media.lgxboom.apk
npx rea-agents@6.7.0 search-android-classes work/com.lge.media.lgxboom.apk ''
npx rea-agents@6.7.0 inspect-android-class work/com.lge.media.lgxboom.apk g6.d
npx rea-agents@6.7.0 inspect-android-method work/com.lge.media.lgxboom.apk g6.d c
npx rea-agents@6.7.0 inspect-android-method work/com.lge.media.lgxboom.apk l7.h3 S3 --overload-index 0
npx rea-agents@6.7.0 trace-android-references work/com.lge.media.lgxboom.apk g6.d --method-name c

# Bulk source tree (already generated; do not regenerate or edit)
../.tools/jadx-cli/bin/jadx -d work/jadx work/com.lge.media.lgxboom.apk

# Constant arguments at DEX call sites
python3 ../.tools/dexcalls.py work/com.lge.media.lgxboom.apk 'BTControllerService;->T('

# SDP: resolve RFCOMM UUID -> channel on a live device (hardware; manual)
python3 ../.tools/sdpdump.py 54:15:89:22:C5:D9
```

REA CLI commands are positional: `<path> [class] [method]`; options such as
`--overload-index` select an overload. Ambiguous method requests are rejected
on purpose — inspect the class first.

## Protocol facts (do not re-derive casually)

Frame, per PROTOCOL.md and confirmed by the PL7:

```
41 54 <model> <cmd> <len> <payload...> <chk>
chk = (-(len + sum(payload))) & 0xFF        total = 6 + len
```

Transport:

- Classic SPP over RFCOMM. Standard UUID `00001101-…`; XBOOM UUID
  `048a4c64-8a12-4231-b48e-4e81a3e28469` only when the device name starts with
  `xboom`.
- PL7 RFCOMM: channels **1 and 2** speak AT; 4 and 13 open but answer
  `ff 55 02 00 ee 10`. Never assume "connect() succeeded" means XBOOM — probe
  with a keepalive.
- One SPP client at a time; disconnect the phone app before testing.
- SPP is not an A2DP transport. Outbound `0x0A`/`0x0B` are playback-state
  notifications for the speaker display; `0x0C` is only the speaker's inbound
  stop request to the app (`g6.l.D`). On 2026-10-25 those frames did not pause
  a Firefox stream playing to the PL7 over A2DP. Host transport goes through
  MPRIS/PipeWire (`xboom_media.py`, `playerctl`). Transport commands do not
  open SPP; the old display frames remain reachable as raw `send`/`raw`.

PL7 values:

| Item | Value |
|---|---|
| working major byte | `0x07` (the app's `k6.a` default; the 0xFF draft was wrong) |
| query reply | `41 54 0d 16 03 00 0a 05 ee` → peer id `0x0D`, reported minor 5; the same PL7 later reported 4 and 3, so treat the last byte as reported, not a stable build id |
| peer id as major | accepted but had **no audible effect** — do not auto-apply it |
| volume | `41 54 07 02 02 <state> <level> <chk>`, level 0..30 ≈ 0..100 % |
| volume readback | echo `07/02 [state, level]`; `07/03` block byte `[3]` matches (verified) |
| EQ preset | `07/1F [00, preset]`; PL7: Standard `0x02`, SOUND BOOST `0x88`, Custom `0x91` |
| LED theme | `0x49 [0, theme]`; only the device-advertised subset is valid. PL7 advertises `0`, `16` party, `19` water, `20` forest, `26` jellybean (no `23` My Style). Echo `07/49 [00, theme]` |
| supported lists | `0x49 [02]` -> `[02, theme...]`; `0x49 [05]` -> `[05, theme, count, colour...]...`; `0x49 []` -> `[00, theme]`. PL7: themes `10 13 14 1a 00`, jellybean colours `20..25` |
| Jellybean colour | `0x49 [7, speed, beat, colour]` with theme 26; colour IDs 20 watermelon, 21 very blue, 22 sour lemon, 23 bubblegum, 24 very cherry, 25 blended. Speed 1 slow/0 moderate/2 fast; byte 2 is the app's BEAT LIGHTING toggle. Query `[7]` -> `[07, speed, beat, colour]`; echo observed on the PL7 |
| Party/Water/Forest beat/flicker | `0x49 [3, 1]` on touch-down, `[3, 0]` on touch-up (`tabhost/f.java:53,67`); the app's party string is "It flickers if you touch it." PL7 echoes `07/49 [03 16]`; visible effect unverified |
| My Style colour | `0x49 [4, speed, beat, bitmask]` with theme 23; bit N enables `a6.n.f175k` colour N. Only on models that advertise theme 23; the PL7 does not, so do not expose it there |
| lighting mood | `0x69 [1, mood]` (0 off, 1 ambient, 2 nature, 3 party, 4 nature brightness); the first byte of `0x6D/0x6E/0x73`, **not** a zone |
| state byte | `0x1E` on PL7, learned from inbound cmd `0x02`; `0x28` is the `k6.a` default |
| keepalive | `41 54 00 0b 00 00` every 3 s → `41 54 00 0b 01 07 f8` |
| query | `41 54 07 16 00 00` (major 0 also answers with a shorter reply) |
| App Connect | speaker sends `41 54 00 14 06 <mac6> <chk>`; app acks with major 0, cmd `0x14`, payload `01 <mac6>` |
| sleep timer | major **0x0D** (hardcoded in `BTControllerService.B1`), `41 54 0d 14 02 <on> <min> <chk>`; accepted silently, state unverified |
| one-touch | major **0x0D** (hardcoded in `BTControllerService.y1`), `[0]` or `[1,a,b,c,mode]` |
| settings | major **0x0D**, one-byte payload: DRC, auto volume, AV sync, LED display, ...; `0x06` and `0x2D` verified on the PL7 from `xboom`, others may not reply |
| USB media | major **0x41**, file list/track selection; `0x0D` is the settings channel, `0x00` the controller channel |

Major-channel map (the first byte after `41 54`):

- `device` — learned model byte, default **7**; volume, transport, lighting, EQ, DJ, karaoke.
- `0x0D` — settings, sleep timer, one-touch, healing colour; hardcoded by the app.
- `0x41` — USB media browsing and playback.
- `0x00` — keepalive, query, App Connect ack, disconnect.
- `0x0E` — firmware transfer.
- `0x0C` — CDN progress poll (not a device control).

Do not assume a command is device-major just because it changes a device setting:
the app sends many settings to 0x0D. `xboom_atlas.py` is the source of truth.

BLE (secondary channel, not used by the CLI): service
`B02077C0-13BE-11E5-BA08-0002A5D5C51B`, write `…E5…`, notify `…E6…`.
Notifications observed as ASCII `"8"`, `"9"`, `"A"`, `"B"`.

## Python tools

| File | Role |
|---|---|
| `xboom_proto.py` | Pure codec: `build`, `parse_stream`, `fmt`, command names, risky-command set. No sockets. |
| `xboom_atlas.py` | Command atlas: every (major, cmd) the app sends, payload shapes, enums, provenance. `./xboom_atlas.py --json` dumps it. |
| `xboom_link.py` | RFCOMM connect + protocol probe. Sockets live only here. |
| `xboom_devices.py` | BlueZ discovery, ranking/selection (MAC or name), last-device cache. `bluetoothctl` is the only source. |
| `xboom_session.py` | Session state shared by the menu and the CLI: keepalive, App Connect ack, learned bytes, counters, reconnect. |
| `xboom_capture.py` | btsnoop analysis: H4 -> L2CAP -> RFCOMM -> AT frames, with direction and timestamps. No sockets. |
| `xboom_media.py` | Host media control through MPRIS (`playerctl` -> PipeWire -> BlueZ). Stdlib only; no socket and no import-time I/O. |
| `xboom_cli.py` | One-shot subcommand CLI (`--json`, `--dry-run`, safety checks); numbered menus fill omitted commands/values in a terminal. |
| `xboom` | Launcher: `./xboom <command>` -> CLI, `./xboom menu` -> menu, no args -> menu. |
| `xboom.py` | Menu CLI (default entry for interactive use). |
| `xboomctl.py` | Legacy one-shot CLI; kept working, superseded by `xboom_cli.py`. |
| `tests/test_xboom_proto.py` | codec and argument parsing. |
| `tests/test_xboom_atlas.py` | atlas integrity, overloads, enum values. |
| `tests/test_xboom_devices.py` | BlueZ parsing, ranking, prompts, cache, name/MAC resolution. |
| `tests/test_xboom_session.py` | session state, learning, volume, automatic ack; no sockets. |
| `tests/test_xboom_cli.py` | dry-run matrix, payload bytes, JSON, safety refusals, interactive picker. |
| `tests/test_xboom_capture.py` | synthetic btsnoop: reassembly, split frames, noise resync. |
| `tests/test_xboom_media.py` | MPRIS action/fallback/dry-run paths with a fake `playerctl`; no D-Bus. |

Rules:

- **Stdlib only.** No pip packages, no curses/TUI frameworks. Python 3.10+.
- Host media control is optional: `xboom_media.py` shells out to `playerctl`
  when it is present. Never install or upgrade it automatically; a missing
  binary is a clear runtime error, and every other command still works.
- `xboom_proto.py` is the single framing implementation. Do not copy
  `build`/`parse` into a new tool; extend the codec and reuse it.
- `xboom_atlas.py` is the single command table. Add new (major, cmd) rows there
  with payload, feature and source; the CLI help and labels read from it. Do not
  keep a second list of command names in a tool.
- `xboom_session.py` is the single session implementation. The menu and the CLI
  must both use it; do not grow a second keepalive/ack/learn loop.
- One-shot commands go through `xboom_cli.py`; `./xboom <cmd>` dispatches there.
  Keep `xboomctl.py` working for existing scripts; do not add features to it.
- In a terminal, omitted commands, sub-actions and required values come from
  numbered menus. Prompt only when stdin and stdout are TTYs; non-TTY and
  `--json` invocations stay strict so scripts never block. Prompts happen
  before any socket is opened; a blank answer (or `0` on a command/action menu)
  cancels without sending.
- Importing any tool must not open sockets or read devices. Tests run without
  Bluetooth.
- Device selection goes through `xboom_devices.py` and BlueZ (`bluetoothctl`).
  No hardcoded MACs. Preference order: connected + SPP + LG/XBOOM, connected +
  SPP, paired + SPP + LG, paired + SPP, connected audio, paired audio, paired,
  everything else. Prompt only when the top tier is ambiguous and the caller
  allows it; scripts pass `--addr MAC|name` and never hang.
- `--addr` accepts a MAC, an exact name/alias, or a unique substring. The env
  var `XBOOM_ADDR` works too. The last successful device is cached at
  `$XDG_STATE_HOME/xboom/last_device` (or `~/.local/state/xboom/last_device`);
  it wins only inside the same preference tier, so a connected speaker still
  beats a stale cache.
- Do not hardcode the model or state byte in new code paths; use
  `link.model`/`link.state`, expose overrides, and show what was learned.
  Defaults exist only as starting points for a PL7.
- Every command you initiate prints the exact frame (`tx …`) before it leaves.
  Automatic traffic (the 3 s keepalive and the App Connect ack) is sent
  silently so it cannot scroll the prompt. Inbound printing is off by default;
  menu 4 or `./xboom.py monitor` turns it on. Keep monitor output compact
  (`fmt(..., raw=False)`) and keep `hexdump` for raw bytes. Command replies
  are manual traffic; keepalive replies and App Connect are automatic and stay
  hidden on the one-shot CLI too.
- Command labels are direction-aware. The same byte means different things
  inbound and outbound: inbound `0x0B` is a keepalive reply (or a pause request
  from the speaker), not "pause"; inbound `0x14` is App Connect, not the sleep
  timer. Add an `INBOUND` label only with evidence, never by copying the
  outbound table.
- `play`/`pause`/`stop` are host-media controls, not SPP commands. They must
  work without a speaker and never open RFCOMM; use `send`/`raw` for the
  display notification frames, and `stop` must never build `0x0C` outbound.
- Keep the main menu to one print per session/action sequence. It is reprinted
  on an empty prompt and by `help`, not after every command. Submenus may
  reprint because their labels carry live state.
- Interactive generic `send` refuses firmware transfer (`0x0E`) and
  factory/reset (`0x46`); `raw` is the deliberate escape hatch. Keep that
  split. Guided experimental actions ask for confirmation and say they are
  unverified.
- Connect-time side effects stay limited to the 3 s keepalive and the `0x14`
  ack. Never auto-set volume, playback or lighting. The speaker repeats `0x14`
  immediately after every ack; ack at most once per 5 s or the client loops.
- Bad hex, bad integers, EOF and Ctrl-C must not produce a traceback or kill
  the menu: submenus return to the main menu; Ctrl-C at the main prompt quits.
- The volume level is readable on the PL7: the speaker echoes `07/02` and the
  `07/03` state block carries it at byte `[3]`. Step from the last readback
  (`last_volume`/`reported_volume`); if a model never reports, query once and
  refuse rather than invent a level. Do not reuse the state byte as a level.
- Keep `help`, `COMMAND_WORDS` (tab completion) and the menu in sync when
  adding commands.
- Do not add telemetry, network calls or "phone home" behaviour.

### Adding a protocol command

1. Locate the call site in `work/jadx/` and resolve its constants (REA method
   evidence, `.tools/dexcalls.py`).
2. Confirm direction, major byte and payload shape; note whether it is
   observed or inferred.
3. Add the row to `xboom_atlas.py` with cmd, payload, major policy, feature and
   source. Add a builder/subcommand only when the payload is unambiguous;
   ambiguous shapes stay in `send`.
4. The menu, CLI help and labels read from the atlas; do not maintain parallel
   command lists. Add a payload test for every new builder.
5. If the change is unverified on hardware, mark it "static inference" in the
   command note and keep the confirmation path for the risky commands.
6. Update PROTOCOL.md (and its evidence index) in the same change.

## Documentation rules and known defects

- PROTOCOL.md is the claim ledger: observed vs inferred, with class/method
  references. REPORT.md is the narrative; its "Limits and unknowns" section
  must stay truthful.
- Do not "clean up" hedged wording. If a statement is uncertain, keep the
  uncertainty.

Known documentation defects (fix with evidence when touched):

- **Fixed 2026-10-24: model-byte claim.** PROTOCOL.md said the major started at
  0xFF and was learned via `g6.l.E` → `k6.a.oa()`. DEX evidence: `k6.a.y1()`
  defaults to **7** (`f15443d`); `oa()` sets the DJ-pad id `N1()` (default 255),
  and `g6.l.E`'s 10-byte frame is DJ-pad state. `da()` is the model setter and
  is called from `g6.l.J` (not decompiled). Both docs were corrected.
- **Fixed 2026-10-24: `0x2B` is not EQ.** `n6/r0.java:33-44` is the DJ-pad
  toggle (payload `[pad, 1<<effect]`), logged as `DJ_PAD`. The old row claimed
  an EQ band. EQ lives at `0x1F`/`0x5C`.
- **Fixed 2026-10-25: `eq status` needs a `[00]` payload.** The PL7 answered
  `07/67 [00]` with the 38-byte EQ block and ignored an empty payload, so the
  CLI's `eq status` was silent. `xboom_session.query_all` already used `[00]`.
- **`0x1F` band forms differ.** `i7/f0.java:193` uses `{3, level0, level1}` for
  the two-band dialog; `:196` uses `{1, level0, level1, level2}` for three
  bands. `i7/g.java:369,394,441` uses `{1, band_hi, band_lo, level}` for a
  single band. The CLI sends subtype 3 for two values and subtype 1 for three;
  the single-band form stays available through `send` until hardware confirms
  the ambiguity.
- **Fixed 2026-10-25: outbound `0x0C` "stop" was a direction error.**
  `evidence/source-g6.l-D.smali` handles `0x0A/0x0B/0x0C` as inbound playback
  requests; `PlaybackService.java:821,928` shows
  the only outbound transport frames are the `0x0B`/`0x0A` display
  notifications. The atlas row, CLI/menu commands and tests claimed an
  outbound stop that does not exist. Hardware confirmed the old SPP frames do
  not pause A2DP; `xboom` now controls host media through MPRIS, and raw
  `send`/`raw` remains available for the notification frames.
- **`0x6D` forms.** The common form is 3 bytes `[mood, subtype, value]`;
  `c6.c.d` defines `CHANGE_COLOR_PICK=1`, `CHANGE_BRIGHTNESS=3`,
  `CHANGE_COLOR_SET=4`. The 7-byte RGB form is
  `[mood, CHANGE_COLOR_PICK, MY_PICK=3, slot, r, g, b]`
  (`u7/u.java:259,272`). The first byte is the mood, not a zone.
- **Volume scale is not uniform.** PL7 accepts 0..30; the app/other models may
  use 0..100. `xboom.py` and `xboom_cli.py` default to `--vol-max 30`;
  `xboomctl.py` keeps 100, with `--vol-max` to clamp. Do not silently unify.
- **State-byte default differs by tool.** `xboom.py`/`xboom_cli.py` use the PL7
  observed `0x1E`; `xboomctl.py` keeps the `k6.a` default `0x28`. Both are
  overridable; learn the real value from a cmd `0x02` frame.
- **Fixed 2026-10-25: lighting theme vs mood.** `0x49 [0, n]` selects an LED
  theme (`a7/i.java:73`, `z6/b.java:135`), with IDs `0` and `16..26`; the old
  `LightingMode` enum wrongly offered `1/3/4`. `0x6D/0x6E/0x73` address a
  **mood** (`c6.c$e`, values `0..4`) in their first byte, selected first with
  `0x69 [1, mood]`; the CLI called it `--zone` and defaulted it to 0 (off), so
  colour/brightness/party appeared to do nothing. CLI now has
  `lighting theme|mood`, defaults colour/brightness to ambient and party to the
  party mood. My Style is separate: `lighting my-style <colour>` sends
  `0x49 [4, speed, beat, bitmask]` after selecting theme 23, but only on models
  that advertise theme 23. The PL7 advertises themes 0/16/19/20/26 only and has
  no mood path; its colour grid is Jellybean 26 via `lighting jellybean
  <colour>`. The CLI probes `0x49 [02]/[05]` and `0x69 [0]/[2]` and refuses
  unsupported actions instead of sending no-ops. Interactive lighting connects
  once before the action menu, lists the advertised themes directly in the
  device order, marks the current theme, filters colours, and prompts
  Jellybean speed and BEAT LIGHTING; it reuses that session for the action. Party/Water/Forest can send the app's touch
  frame with `lighting theme <theme> --beat on|off`.
- **`0x14` is overloaded.** It is the sleep-timer command outbound (major 0x0D)
  and the App Connect frame inbound/ack (major 0). Disambiguate by direction
  and major byte.
- **`0x1F [0, preset]` selects, it does not read.** Sending it changes the EQ
  preset (verified on the PL7). Read EQ state with `0x67`; do not put `0x1F`
  in a status/query sweep. This was learned the hard way and restored.
- **App Connect `0x14` is a feedback loop if acked every time.** The speaker
  re-sends it immediately after each ack; rate-limit to one ack per 5 s.
- **Settings channel 0x0D acceptance is unverified.** The app hardcodes major
  13 for settings toggles; the PL7 rejected major-13 audio commands. Confirm
  with a capture before claiming the settings channel works.

## Testing and verification

Fast, hardware-free:

```bash
python3 -m unittest discover -s tests -v
python3 -m py_compile xboom*.py
printf '0\n' | ./xboom.py --dry-run              # menu exits cleanly
./xboom devices                                 # BlueZ list + ranking
./xboom --dry-run volume 15                     # one-shot CLI
./xboom --dry-run stop                          # host media action, no socket
./xboom --dry-run send 7 0x0b                   # raw SPP display frame, never 0x0c
./xboom status                                  # auto-select / cached device
./xboom --dry-run --json lighting color 255 0 0
./xboomctl.py --dry-run --addr AA:BB:CC:DD:EE:FF volume 30
./xboom.py --decode '41 54 0d 16 03 00 0a 05 ee'
./xboom capture evidence/capture-*.btsnoop      # offline, no Bluetooth
./xboom_atlas.py --json > /tmp/atlas.json        # command table snapshot
```

Checklist for CLI changes:

- [ ] Codec round-trip and split-read cases still pass.
- [ ] `--dry-run` prints actions/frames and executes nothing, including
      `playerctl`; no socket is opened.
- [ ] Transport commands work without a speaker and never open RFCOMM; raw
      display frames go through `send`/`raw`, and `stop` never sends outbound
      `0x0C`.
- [ ] A connected session is quiet at the prompt: no keepalive/ack spam, and
      inbound frames appear only after monitor is enabled.
- [ ] Inbound labels are direction-aware (0x0B ≠ "pause", 0x14 ≠ "sleep timer").
- [ ] Bad input does not crash the menu or the CLI; Ctrl-C at a submenu returns.
- [ ] The interactive picker prompts only on a TTY; piped and `--json` calls
      still fail with argparse usage errors.
- [ ] A fresh connection still sends only keepalive + `0x14` ack.
- [ ] Every new builder has a payload test with the exact bytes.
- [ ] `xboomctl.py` one-shot output is unchanged unless the change is intended.

With hardware attached, only run the frames you mean to send, report each
action, and state that no firmware/reset command was sent. Hardware tests are
never part of the default test run; say "not executed" when they were skipped.

Hardware permission note: Linux needs BlueZ and either root,
`CAP_NET_ADMIN`, or the `bluetooth` group depending on the stack. A missing
permission is an environment problem, not a protocol failure.

## Accepted gaps and limits (closed 2026-10-31)

These are known and accepted; do not present them as pending work, and do not
reopen them without a user decision recorded in PLAN.md.

- `g6.l.D/E/F` (10k-instruction inbound handlers) are only partly decompiled;
  the inbound command map is incomplete. This is an accepted unknown.
- `libsupport.so` (3.7 KB) and `getDecrypted`'s key material are unanalysed and
  permanently excluded with the telemetry/cloud boundary; the decrypted API
  payloads stay unknown.
- The UI map (`UI.md`) leaves the UltraGear settings layout unresolved:
  `bb.s.onCreateView` is not decompiled. This is accepted.
- Transport is observed **not** to be an SPP control: outbound `0x0A`/`0x0B`
  are display notifications and `0x0C` is inbound-only. Host media control is
  verified through MPRIS; lighting colour/brightness/strobe effects, input
  selection and the sleep timer remain static inferences on the PL7. LED
  theme selection is observed (`07/49 [00 10]` after selecting party).
- Signature identity is internally consistent, not authenticated against a
  known LG key.
- Exported receivers were judged from the manifest only; runtime reachability
  was not tested.

## Keeping this file honest

Update AGENTS.md whenever the tool layout, verified protocol facts, or the
safety rules change. Do not add speculative findings here; put them in
PROTOCOL.md with their evidence level, or leave them out.
