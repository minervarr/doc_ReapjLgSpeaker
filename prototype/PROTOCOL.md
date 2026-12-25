# LG XBOOM control protocol — static reconstruction

Target: `com.lge.media.lgxboom` 1.12.41 (base APK SHA-256 `0b600ac5…8f573d`).
The command table began as a **static** reconstruction from the APK; rows later
confirmed on an LG-PL7 are marked `observed`. The APK itself was never executed
and no app code was instrumented. Confirmed-by-code items name the class/method
they came from; the rest is marked as inference. Analysis closed 2026-10-31
(see `../AGENTS.md`).

## Two control channels

| Channel | Role | Where |
|---|---|---|
| Classic Bluetooth RFCOMM (SPP) | main command/status channel, binary frames | `g6.d` (client), `g6.l` (receiver/state machine) |
| BLE GATT | secondary (seamless playback, a few string commands) | `v5.a`, `u6.i0`, `a6.n` |
| A2DP / AVRCP | audio + absolute volume fallback | `PlaybackService.P0` |

For "rawest control", the SPP channel is the target: it carries every setting
the app exposes (lighting, EQ, party mode, sleep timer, inputs, firmware).

## Connecting (RFCOMM)

```
UUID standard : 00001101-0000-1000-8000-00805f9b34fb   (a6.n.a)
UUID XBOOM    : 048a4c64-8a12-4231-b48e-4e81a3e28469   (a6.n.b)
```

`g6.d.b.<init>`: `createInsecureRfcommSocketToServiceRecord(uuid)` where the
XBOOM UUID is used **only if `BluetoothDevice.getName().startsWith("xboom")`**,
otherwise the standard serial-port UUID. On Linux the UUID is resolved to an
RFCOMM channel via SDP (`sdptool browse <MAC>`), then:

```python
s = socket.socket(AF_BLUETOOTH, SOCK_STREAM, BTPROTO_RFCOMM)
s.connect((mac, channel))
```

The socket is insecure (no authenticated pairing required beyond the link key).

## Frame format

Built in `g6.d.c` (methods `a/b/c`), parsed in `g6.d.c.run`:

```
offset 0   'A' 0x41
offset 1   'T' 0x54
offset 2   model id        (major)
offset 3   command         (minor)
offset 4   payload length  (N)
offset 5.. payload[N]
offset 5+N checksum
total length = 6 + N
checksum = (-(N + sum(payload))) & 0xFF
```

Examples (from code):

- play:   `41 54 <model> 0A 00 00` (display notification; not an A2DP control)
- pause:  `41 54 <model> 0B 00 00` (display notification; not an A2DP control)
- stop:   no outbound frame — `0x0C` is only an inbound speaker request
- volume: `41 54 <model> 02 02 <state> <vol> <chk>`   (`PlaybackService.T1`)

Receiver resynchronises on `41 54`, reads length at offset 4 and then waits for
`length+1` more bytes. There is a `checkSum error` log in `g6.d`; treat a
mismatch as a dropped frame.

`model id` is the outgoing major byte. `k6.a.y1()` returns it, and its
initialiser is **7** (`k6.a.f15443d`). Device-channel senders pass
`v0().y1()` as the model; the settings, USB, controller and firmware channels
pass literal majors (see "Command space"). There is no caller of the setter
`k6.a.da(byte)` in the decompiled tree except `g6.l.J` (inbound device-info
handler, not decompiled; DEX call sites pass 0x41, 0x50–0x52, 0x08–0x0A and
0xC0–0xC3 as candidate model ids), so the learning path is real but only
partially mapped.

Correction to an earlier draft of this file: `g6.l.E`'s `v0().oa(bArr[5])` does
**not** set the model byte. `oa()` initialises `k6.a.N1()` to 255; `N1()` is the
selected DJ-pad id, and the 10-byte inbound frame (`bArr[4] == 5`) carries that
pad plus four DJ effect levels (`pa(0..3)` → `O1(i).f17232d`). The `0xFF` value
belongs to that field, not to the model. Audio commands sent with major 0x0D
on the PL7 were accepted without audible effect, as observed; the app's own
device-channel default is 7.

## Command space (minor byte)

The app uses several major-byte channels. Each table below states which major
the senders use; "device" means `k6.a.y1()` (default 7). Rows marked
**observed** were seen on the PL7; the rest are static call-site
reconstructions. `T()`/`S()`/`R()` below are the three senders in
`BTControllerService` (payload, one-byte payload, no payload); all three end in
`g6.d.k/i/j` and the same frame builder.

### Device channel (major = device)

| Cmd | Meaning | Payload | Evidence |
|---|---|---|---|
| 0x02 `2` | set volume | `[state, volume]` or `[state, volume, extra]` | `PlaybackService.T1`, `PlaybackService.P0`; observed on PL7 |
| 0x0A `10` | playback-state notification: playing (speaker display) | — | `PlaybackService.java:928`, `e7.r.o.run`; not a transport control |
| 0x0B `11` | playback-state notification: paused (speaker display) | — | `PlaybackService.java:821`, `e7.r.p.run`; not a transport control |
| 0x14 `20` | one-touch sleep timer | `[on, minutes]` / `[0, 0]` for off; **major 13** | `BTControllerService.B1` (hardcoded 13) |
| 0x0F `15` | media navigation (no payload) | — | `l7/h3.java:451` (R sender) |
| 0x10 `16` | media navigation (no payload) | — | `l7/h3.java:459` (R sender) |
| 0x11 `17` | media navigation (no payload) | — | `l7/h3.java:467` (R sender) |
| 0x12 `18` | media navigation (no payload) | — | `l7/h3.java:443` (R sender) |
| 0x15 `21` | list/page request | `[2, hi, lo]`, `[3, hi, lo]`, `[7, hi, lo, pos_hi, pos_lo]` | `g6.l.X/Y/Z/a0/b0`, `l1.java:1239,1314` |
| 0x1F `31` | equalizer bands | `[0, preset]`, `[3, level0, level1]` (two-band), `[1, level0, level1, level2]` (three-band), `[1, band_hi, band_lo, level]` (single band; same shape as three-band, context-dependent) | `i7/f0.java:193-305`, `i7/g.java:369,394,441`, `i7/s.java:229,378` |
| 0x2A `42` | DJ pad effect | `[pad, e0, e1, e2, e3]` | `n6/f.java:898`, `n6/f0.java:2576-2586` |
| 0x2B `43` | DJ pad effect toggle | `[pad, 1<<effect]` / `[pad, 0]` | `n6/r0.java:33-44` (logged as `DJ_PAD`) |
| 0x2E `46` | per-channel volume | `[channel, level+50]` or reversed | `n6.f0`, `n6.f0.java:538,546` |
| 0x3A `58` | radio preset clear | `[1, 1]` | `d7/k.java:86` |
| 0x3E `62` | multi-jukebox | `[1,0]`, `[3,1,mode,-1,-1,-1]`, `[7,on]`, `[1,4,n,…]` | `c7/q.java:219-2428` |
| 0x46 `70` | folder/track select | `[0, index_hi, index_lo]` | `q6/e.java:72`, `n6/f0.java:2618` |
| 0x46 `70` | factory/reset dialog action | `[1,0,0]` | `m6/b.w1` — destructive; disambiguate by first byte |
| 0x47 `71` | healing-therapy colour | `[1, 1, r, g, b]`; **major 13** | `HealingTherapySettingFragment.java:335-336`, `a6.r` (`XO3`=255,22,0), `a6.s` |
| 0x48 `72` | dual play / twin mode | `[0, on]` / `[1, 1]` | `o6/g.java:159`, `o6/e.java:47` |
| 0x49 `73` | lighting theme / LED pattern | `[0, theme]`, `[3, on]`, `[4, speed, beat, bitmask…]`, `[7,1,on,theme]` | `a7/i.java:73`, `z6/b.java:135`, `b7/h.java:143-212`, `b7/l.java:152-227` |
| 0x4E `78` | karaoke pitch/key | `[level]` | `y6/d.java:119,150,506,537` |
| 0x51 `81` | karaoke voice canceller | `[0|1]` | `y6/d.java:473` |
| 0x57 `87` | karaoke mic volume | `[level]` | `y6/d.java:889` (mic branch) |
| 0x58 `88` | karaoke echo mode | `[0|1|2]` | `y6/d.java:400-435` |
| 0x59 `89` | karaoke vocal effect | `[0, effect]` | `y6/g.java:66` |
| 0x79 `121` | karaoke guitar volume | `[level]` | `y6/d.java:889` (guitar branch) |
| 0x5A `90` | one-touch mode | `[0]` or `[1,a,b,c,mode]`; **major 13** | `BTControllerService.y1:1376-1385` (hardcoded 13) |
| 0x5C `92` | EQ enabled bitmask | `[0, mask]` | `i7/s.java:160`, `ya/g.java:223` |
| 0x60 `96` | DJ cue | `[subtype, side]` (0 move, 1 set; side 0 left, 1 right) | `n6/f0.java:2662,2672` |
| 0x61 `97` | DJ toggle | `[0, 0|1]`, UI action unresolved | `n6/f0.java:2730,2736` |
| 0x63 `99` | DJ pad parameters | `[pad, values…]` | `n6/f0.java:825-858,2694` |
| 0x64 `100` | DJ jog wheel | `[side, (angle>>8)|0x80, angle&0xff]` | `n6/f0.java:376,607,1182,1208` |
| 0x67 `103` | equalizer status query | `[00]`; the PL7 ignores an empty payload | `g6.l.E`, `i7/g.java:302`; observed 2026-10-25 |
| 0x68 `104` | auto-DJ | `[CHANGE_AUTO_DJ_STATE=1, playmode]` | `l7.h3:499` |
| 0x69 `105` | mood / sound mode | `[1, mood]`, `[3, 0]` (toggle) | `l7.h3:2249`, `d9/i.java:216`, `n8/j.java:107-109` |
| 0x6B `107` | EQ preset reset | `[RESET=2]` (sent with `S`) | `u7/u.java:347` |
| 0x6D `109` | lighting colour/brightness | `[mood, CHANGE_COLOR_SET=4, index]`, `[mood, CHANGE_BRIGHTNESS=3, level]`, 7-byte RGB form `[mood,1,3,slot,r,g,b]` | `d9/i.java:55-56`, `l7/h3:2279`, `u7/u.java:259,272` |
| 0x6E `110` | party strobe | `[mood, CHANGE_PARTY_STROBE_FEATURE_STATE=1, on]` | `l7.h3:3961` |
| 0x70 `112` | user EQ | 4-byte edit or 69-byte preset blob | `oa/z.java:485`, `ItemUserEqEditPager.java:165` |
| 0x71 `113` | ultragear lighting | `[0,1,0,1,r,g,b]`, `[0,3,brightness]` | `ab/h.java:59-247` |
| 0x73 `115` | candle effect | `[mood, CHANGE_CANDLE_EFFECT_FEATURE_STATE=1, on]` | `l7.h3:3237` |
| 0x74 `116` | stage/custom lighting | `[subtype, value]` | `l7/h3.java:2450,2543,2964` |
| 0x75 `117` | dot animation | `[CHANGE_DOT_ANIMATION_STATUS=0, on]`, `[DOT_ANIMATION_LIST_INFO=1, list_subtype, …]`, `[CHANGE_PLAYBACK_STATUS=4, …]` | `p7/h0.java:87-116`, `DotAnimationDrawEditPresenter` |
| 0x76 `118` | woofer lighting | `[subtype, value]`, `[EDIT_…=1, type, index, r,g,b, on]` | `w7/q.java:49-180`, `l7.h3` |
| 0x7C `124` | one-touch failure report | `[1]` | `BTControllerService.r2` |
| 0x7F `127` | dot animation rotate | `[0|1]` | `l7/h3.java:2794` |

### Settings channel (major 13 / 0x0D)

These are hardcoded to major 13 by the app, independent of `y1()`. They are
device settings, not audio transport; on the PL7, major 13 audio commands had
no effect, so the acceptance of this channel is still unverified.

| Cmd | Meaning | Payload | Evidence |
|---|---|---|---|
| 0x06 | beep sound | `[0|1]` | `v9/k.java:87-98` |
| 0x07 | settings toggle (getter `o6()`) | `[0|1]` | `s9/y0.java:482` |
| 0x09 | DRC | `[0|1]` | `bb/s.java:557` |
| 0x19 | TV remote | `[0|1]` | `s9/y0.java:518` |
| 0x1A | AV sync | `[ms]` | `s9/y0.java:108-128` |
| 0x1C | auto volume | `[0|1]` | `s9/y0.java:342` |
| 0x1D | settings toggle (getter `j6()`) | `[0|1]` | `s9/y0.java:314` |
| 0x20 | karaoke state query | — | `y6/d.java:826` |
| 0x28 | user-EQ enable | `[0|1]` | `i7/s.java:219` |
| 0x2D | auto power management | `[0|1]` | `bb/s.java:545` |
| 0x2E | per-channel volume query | — | `PlaybackService.java:281` |
| 0x33 | settings toggle (getter `k7()`) | `[0|1]` | `l7/h3.java:4347` |
| 0x34 | headphone gain | `[0|1]` | `l7/h3.java:2364` |
| 0x35 | auto power on | `[0|1]` | `s9/y0.java:382` |
| 0x36 | settings toggle (getter `R6()`) | `[0|1]` | `l7/h3.java:3568` |
| 0x37 | UAC 2.0 | `[0|1]` | `l7/h3.java:2558` |
| 0x39 | AUX out gain | `[0|1]` | `bb/s.java:178` |
| 0x41 | USB input stereo/surround | `[1 stereo|0 surround]` | `l7/h3.java:222-230` |
| 0x48 | audio guidance | `[0|1]` | `v9/k.java:87-98` |
| 0x49 | LED display | `[0 auto|1 off|2 on]` | `ca/k.java:69-87` |
| 0x4B | settings toggle (getter `a7()`) | `[0|1]` | `s9/y0.java:415` |
| 0x55 | karaoke state query | — | `y6/d.java:827` |
| 0x5B | Bluetooth auto power-on | `[0 off|1 charging|2 always]` | `aa/k.java:67-79` |
| 0x60 | preset sequence | `[0|1]` | `l7/h3.java:557` |

`0x0C` is intentionally absent from the outbound table: it is the speaker's
inbound stop request to the app, not a device control (see "Status / inbound
frames"). The app reflects a paused/stopped local player with the `0x0B`
display notification.

### USB media channel (major 65 / 0x41)

| Cmd | Meaning | Payload | Evidence |
|---|---|---|---|
| 0x0A | play selected track | `[index_hi, index_lo]` | `q6/e.java:288`, `q6/g.java:193` |
| 0x0B | pause | — | `n6/f0.java:1498`; static, only meaningful when USB is the source |
| 0x15 | file list/page request | `[2, hi, lo]`, `[7, hi, lo, pos_hi, pos_lo]` | `q6/g.java:53,181` |
| 0x2E | channel volume | `[level+50, channel]` | `n6/f0.java:3416` |
| 0x5A | one-touch | `[0]` | `n6/f0.java:2212` |

### Controller channel (major 0)

| Cmd | Meaning | Payload | Evidence |
|---|---|---|---|
| 0x0B | keepalive | — | observed on PL7 |
| 0x0D | disconnect | `[type, flag, mac0..mac5, tail]` | `BTControllerService.a0` |
| 0x14 | App Connect ack | `[1, mac0..mac5]` | `o2.java:125`, `l1.java:404`; observed on PL7 |
| 0x16 | query | — | observed on PL7 |
| 0x10 | list request (long form) | `[0, model, 0]` | `l7/h3.java:414,519` |
| 0x11 | selection (long form) | 4 bytes starting `[0, …]` | `l7/h3.java:480` |
| 0x17 | selection/confirm | `[0, …]` | `l7/h3.java:4522`, `s9/y0.java:972` |

### Firmware channel (major 14 / 0x0E)

| Cmd | Meaning | Payload | Evidence |
|---|---|---|---|
| 0x00 | firmware data/control chunk | `[5, size…]`, `[1,1,0,chunk]`, `[seq,1,0]` | `l1.java:992-1013`, `p7/h0.java:108` |

`0x0C/0x02` is not a device control: the app sends it while a CDN download is
running (`s9/y0.java:152`, `bb/s.java:96`).

### Payload sub-type enums recovered from the APK

```
c6.c$a : CURRENT_STATUS=0, CHANGE_CANDLE_EFFECT_FEATURE_STATE=1
c6.c$b : CURRENT_STATUS=0, CHANGE_MOOD=1, SUPPORTED_MOOD_LIST=2, TOGGLE_MOOD=3
c6.c$c : CURRENT_STATUS=0, CHANGE_EQ=1, SUPPORTED_EQ_LIST=2
c6.c$d : CURRENT_STATUS=0, CHANGE_COLOR_PICK=1, SUPPORTED_COLOR_SET_LIST=2,
         CHANGE_BRIGHTNESS=3, CHANGE_COLOR_SET=4, SUPPORTED_COLOR_SET_INFO=5
c6.c$e : OFF=0, AMBIENT=1, NATURE=2, PARTY=3, NATURE_BRIGHTNESS=4
c6.c$f : EQ=0, LIGHTING=1, PARTY_STROBE=2, CANDLE_EFFECT=3
c6.c$g : CURRENT_STATUS=0, CHANGE_PARTY_STROBE_FEATURE_STATE=1
c6.b$a : MORNING=0, AFTERNOON=1, NIGHT=2, SUNSET=0, FOREST=1, OCEAN=2,
         IBIZA=0, RIO=1, VEGAS=2, MY_PICK=3, AURORA=4 (index values used on
         the wire; names repeat across mood groups)
a7.i$a : theme IDs 0 (off), 16 party, 17 firework, 18 space, 19 water,
         20 forest, 21 cityglow, 22 rhythm, 23 my style, 26 jellybean
a6.n.f175k : My Style grid 0 red, 1 yellow, 2 yellow-green, 3 green,
             4 blue, 5 purple, 6 red-purple, 255 random (bit index is the
             list position, so random is bit 7)
a6.q : CURRENT_STATUS=0, CHANGE_AUTO_DJ_STATE=1
a6.t : OFF=0, ON=1
a6.u : CURRENT_STATUS=0, CHANGE_SPECIFIC_BAND_LEVEL=1, RESET=2,
       NOTIFY_EDIT_MODE=3, USER_EQ_PRESET=4
a6.v : DEFAULT=0, USER_EQ=1
a6.w : SPEAKER=0, HEADPHONE=1
a6.p : OFF=0, SHUFFLE=1, SEQUENTIAL=2
b6.a : CHANGE_DOT_ANIMATION_STATUS=0, DOT_ANIMATION_LIST_INFO=1, RESET=2,
       EDIT_MODE=3, CHANGE_PLAYBACK_STATUS=4, DOT_ANIMATION_DIMENSION_RATIO=5
b6.c : TOTAL_SUPPORTED_LIST_NUMBER=0, TOTAL_SUPPORTED_LIST=1,
       TOTAL_FAVORITE_LIST=2, ADD_STRING=3, FAVORITE_MIN=4
e6.a : CHANGE_WOOFER_LIGHTING_STATUS=0, EDIT_WOOFER_LIGHTING_MY_PICK_INFO=1,
       SUPPORTED_LIST=2, CHANGE_PLAYBACK_STATUS=3, RESET=4, PARTY_STROBE=5
a.EnumC0150a : CHANGE_BEAT_LIGHTING=1, CHANGE_BRIGHTNESS=3,
               CHANGE_STAGE_LIGHTING_BRIGHTNESS=4, CHANGE_COLOR_SET=5,
               CHANGE_COLOR_PICK=6, CHANGE_THEME=7
```

The same tables, machine-readable, live in `xboom_atlas.py`; the CLI and the
decoder read from there so help text, validation and labels cannot drift.

### Lighting: theme and mood are different axes

The app uses two independent lighting selectors, and mixing them is the
easiest way to send a frame the speaker ignores:

| Selector | Command | Values | Meaning |
|---|---|---|---|
| LED theme / pattern | `0x49 [0, theme]` | device-advertised subset of 0 off, 16 party, 17 firework, 18 space, 19 water, 20 forest, 21 cityglow, 22 rhythm, 23 my style, 26 jellybean | the visible pattern; sent by the theme picker (`a7/i.java:73`, `z6/b.java:135`) |
| lighting mood | `0x69 [1, mood]` | 0 off, 1 ambient, 2 nature, 3 party, 4 nature brightness | the colour group addressed by `0x6D`, `0x6E`, `0x73`; only on models that answer the mood probe |

The app does not assume every theme exists. It sends `0x49 [02]` and
`0x49 [05]` at connection; `g6.l` parses the replies into the theme picker's
supported list (`k6.a.X2/T2`) and the per-theme colour list:

- `0x49 [02]` -> `[02, theme...]` supported themes;
- `0x49 [05]` -> `[05, theme, count, colour...]...` supported colours;
- `0x49 []` -> `[00, theme]` current theme.

The PL7 (firmware observed 2026-10-25) answers:

```text
07/49 [02 10 13 14 1a 00]                    themes 16, 19, 20, 26, 0
07/49 [05 1a 06 14 15 16 17 18 19]           theme 26, colours 20..25
```

So the PL7 supports party, water, forest, jellybean and off. It does **not**
advertise theme 23 (My Style). The app therefore hides My Style, and the CLI
refuses it instead of sending a frame the device ignores. The device echoes a
forced `[0, 23]` and `[4,...]` write, but that is not a supported capability;
the visible result is not relied on.

`0x6D` (colour/brightness), `0x6E` (party strobe) and `0x73` (candle) carry the
**mood** in their first payload byte, not a zone and not a theme:

- `0x6D [mood, 4, index]` selects a colour set (index 0..4; 3 = my pick);
- `0x6D [mood, 3, level]` sets brightness;
- `0x6D [mood, 1, 3, slot, r, g, b]` writes one my-pick RGB entry;
- `0x6E [mood, 1, on]` and `0x73 [mood, 1, on]` toggle the mood's feature.

Per-theme controls (only for themes the device advertises):

- **Party / Water / Forest beat/flicker effect** — the fragments send
  `0x49 [3, 1]` on touch-down and `[3, 0]` on touch-up; the party string is
  "It flickers if you touch it." The PL7 echoed `41 54 07 49 02 03 01 fa`
  with `07/49 [03 16]`; the visible flicker/beat effect is not visually
  verified. The CLI exposes it as `lighting theme party --beat on|off`.
- **Jellybean (26)** — `0x49 [7, speed, beat, colour]`; `colour` is an
  `a6.n` device ID, 20 watermelon, 21 very blue, 22 sour lemon, 23 bubblegum,
  24 very cherry, 25 blended. `speed` is 1 slow, 0 moderate, 2 fast; `beat`
  is the **BEAT LIGHTING** toggle, 0/1 (`b7/h.java:143-212,356`). The PL7
  advertises 20..25 and echoed `41 54 07 49 04 07 02 01 16 dc` (fast, beat
  on, sour lemon). Query the current values with `0x49 [7]` ->
  `[07, speed, beat, colour]`; the app does this when theme 26 is active
  (`g6/l` subtype 0 branch).
- **My Style (23)** — `0x49 [4, speed, beat, bitmask...]`; bit N enables grid
  position N from `a6.n.f175k` (0 red, 1 yellow, 2 yellow-green, 3 green,
  4 blue, 5 purple, 6 red-purple, 7 random). This is only reachable on models
  that advertise theme 23; the PL7 does not.

The app's theme picker shows the advertised list in the device's order; the
PL7 order is Party, Water, Forest, Jellybean, Off. The interactive CLI now
connects once before the lighting menu, reads these lists, lists those themes
directly, marks the current one, and shows only the applicable actions and
values; selecting Jellybean prompts for colour, speed and BEAT LIGHTING.
One-shot commands re-check before sending.

The app's own colour flow sends the mood first and then the colour/brightness
frames (`BTControllerService.z1`, `d9/i.java:54-56`). It also guards several
lighting paths on the mood not being `OFF` (`l7/h3.java:1379,1388,3419`), so a
colour/strobe frame addressed to mood 0 is not expected to apply. The app
queries the mood path with `0x69 [0]` and `0x69 [2]` only when the device
capability bit is set; the PL7 stays silent for both. The CLI probes the same
two frames and refuses colour/brightness/party/candle/mood on silence.

PL7 observation 2026-10-24/25: `41 54 07 49 02 00 10 ee` selects theme 16 and
is answered with `07/49 [00 10]`; `41 54 07 49 02 00 14 ea` selects forest and
is answered with `07/49 [00 14]`. The `0x69`/`0x6D`/`0x6E` writes produced no
reply on the PL7; their visible effect was not verified.

## Status / inbound frames

`g6.l` receives with the same framing and dispatches on `bArr[2]`/`bArr[3]`
(major/minor). Confirmed inbound behaviours:

- minor `3` with length ≥22: device state block; byte `[6]` bit0, `[7]` →
  state byte used in volume payloads (`Yb`), `[8]` → another field, `[9]` →
  model variant byte for majors `0xAF`/`0xB0` (`fc`).
- 10-byte inbound frame ending in `bArr[4] == 5`: DJ-pad state. `[5]` is the
  selected pad (`k6.a.N1()`, default 255), `[6..9]` are four pad levels
  (`pa(0..3)` → `O1(i).f17232d`) — `g6.l.E`. This was previously misread as
  model identification; see the correction under "Frame format".
- minor `63` (`0x3F`) and `95` (`0x5F`) with major `0xD0`/`0xD1`: boolean
  features (two handlers at `g6.l.G`).
- playback control is a set of **inbound requests**, not acknowledgements:
  minor `10` play, `11` pause and `12` stop are labelled
  `MINOR_TYPE_PLAY/PAUSE/STOP` in `g6.l.D` and handled by the app's own
  player. A physical-button capture was not obtained; the app reflects its
  local player state back with an outbound `0x0A`/`0x0B` display notification
  only, and there is no outbound stop.

The 10k-instruction handlers (`g6.l.D/E/F`) could not be fully decompiled;
their per-command mapping is therefore **partial**. That is the main remaining
gap, and the fastest way to close it is a real capture (see below).

## BLE channel (secondary)

`v5.a.<clinit>`:

```
service        B02077C0-13BE-11E5-BA08-0002A5D5C51B
write char     B02077E5-13BE-11E5-BA08-0002A5D5C51B
notify char    B02077E6-13BE-11E5-BA08-0002A5D5C51B
CCCD           00002902-0000-1000-8000-00805f9b34fb
```

`v5.a.r(service, char, String)` writes a **string** (not bytes).
Notifications observed in `v5.a.o`: `"8"`, `"9"`, `"A"`, `"B"` mapping to
handler messages 50–53. `v5.a.k(String,String)` builds a 7-byte value
`[cmd, mac0..mac5]` used for commands `"9"`/`"A"` on models where
`X4(43)` is true. Known BLE command strings in `u6.i0`: `"38"`, `"A"`.

## On-device findings — LG-PL7 (`54:15:89:22:C5:D9`, fw reported 0.10.5 at capture)

Verified against the real speaker (linked over A2DP from this Linux host).
No firmware/reset command was sent.

| Fact | Value |
|---|---|
| RFCOMM channels accepting connections | 1, 2, 4, 13 |
| XBOOM protocol channels | **1 and 2** (4 and 13 answer with `ff 55 02 00 ee 10` and nothing else) |
| Working command major byte | **7** (`41 54 07 …`) |
| Volume | `41 54 07 02 02 1e <level> <chk>`, level ≈ `0..30` → 0…100 % |
| Volume readback | the speaker echoes `07/02 [1e, level]`; `07/03` state block byte `[3]` matches (verified 15→16→15 on 2026-10-24) |
| EQ preset | `07/1F [00, preset]` selects and is echoed; PL7 IDs: Standard `0x02`, SOUND BOOST `0x88`, Custom `0x91` (verified on 2026-10-24) |
| State byte | `0x1E` (reported in inbound `m=07 c=02` frames; learn it, don't hardcode) |
| Keepalive | `41 54 00 0b 00 00` every 3 s → reply `41 54 00 0b 01 07 <chk>` |
| Query | `41 54 00 16 00 00` → `41 54 00 16 01 00 <chk>` |
| With major 7 | query returns `41 54 0d 16 03 00 0a 05 <chk>` (0x0D = peer id, 0a 05 = reported 0.10.5; later sessions reported 0a 04 and 0a 03) |

Observed session start (speaker → host), no request needed:

```
41 54 00 14 06 28 d0 ea 86 f3 ca d5     ; App Connect: peer adapter MAC
```

`o2.java` answers it with `T(0, 0x14, 7, [0x01, mac0..mac5])`; the speaker
re-sends the same 0x14 frame **immediately after every ack**. A client that
acks each repeat creates a tight loop (observed: 104 acks in 1.5 s), so ack at
most once per few seconds. The channel stays open without the ack, but the app
sends it and a rate-limited ack is harmless.

Audio commands sent with major `0x0D` (the query-reply byte) were accepted
without error but had no audible effect on this model; major `7` did. Settings
and sleep/one-touch commands are a different story: the app hardcodes `0x0D`
for those (see the channel tables). Treat the major byte as per-model and
per-channel.

Confidence: framing, keepalive, query, volume (write **and** readback), EQ
preset selection, App Connect and LED-theme selection are observed on the PL7.
The inbound `0x0A/0x0B/0x0C` playback mapping is static from `g6.l.D`; the
outbound effect was tested and is **not** an A2DP control. Colour/brightness/
strobe effect, input selection, karaoke and the sleep timer remain static
inferences or have only query replies observed.

The outbound transport frames are **not** A2DP controls. On 2026-10-25, with
Firefox playing to the PL7 over A2DP, sending `07/0A`, `07/0B` and `07/0C` had
no audible effect: the source kept playing and `playerctl` still reported
`Playing`. On the phone the app's own player works because the speaker sends
these inbound requests and the app pauses locally; the app cannot pause a
remote source through this channel. On Linux, control the source through MPRIS
(`playerctl`), which is what `xboom play|pause|stop` now does. The raw display
frames remain available through `send 7 0x0a` / `send 7 0x0b` for protocol
experiments; they are not exposed as transport controls.

## Observed app initialization — capture 2026-10-24

First real btsnoop from the phone (Moto G06, Android 15) with the official app
connected to the PL7 over SPP:

| Item | Value |
|---|---|
| File | `evidence/capture-ui-session-2026-10-24.btsnoop` |
| SHA-256 | `045737060df5635a382123e8d21f665c952d9ec8fc4547f498072ccaaba6239c` |
| Window | 2026-10-24 22:48:47Z .. 23:21:01Z (32 min) |
| Records | 2383 (882 ACL, 1177 events, 324 commands) |
| SPP channel | L2CAP PSM 3, host tx CID 3137 / peer tx CID 65 |
| Frames | 88 AT frames in the connection burst (46 tx, 42 rx) |

The app's first second on the channel is a **capability handshake**. Every
command below was sent by the app and is listed with the reply it received
(empty = no reply observed):

| Request | Reply | Meaning |
|---|---|---|
| `00/15` — | — | probe |
| `00/20` — | `00/20` 6 bytes `<mac6>` | peer adapter MAC |
| `00/16` — | `00/16` `[00]` | query, controller namespace |
| `00/17 [0f]` | `00/13 [00]` | probe |
| `00/0b` — | `00/0b [07]` | keepalive |
| `00/04` — | `00/04 [07 60]` | probe |
| `00/06` — | `00/06` 101-byte blob | capability blob (short form) |
| `00/08` — | `00/08` 16-byte blob | capability blob (long form) |
| `00/13` — | `00/13 [00]` | probe |
| `00/19` — | `00/19 [12]` | probe |
| `07/03` — | `07/03` 17 bytes `ff001e0f…` | state query → state block |
| `07/48` — | `07/48 [00 01 00 00 03]` | dual-play state |
| `07/5e` — | `07/5e [00]` | unknown status query |
| `07/47` — | `07/47 [00]` | healing status query |
| `07/49 [02]` | `07/49` 6 bytes `021013141a00` | lighting state |
| `07/49 [05]` | `07/49` 9 bytes `051a06141516171819` | lighting state |
| `07/49` — | `07/49 [00 00]` | lighting current status; byte `[1]` is the theme (`00` at capture time) |
| `07/67 [00]` | `07/67` 38 bytes | EQ state block |
| `07/1f [00 02]` | `07/1f` 9 bytes / `07/1f [00 91]` | EQ preset state |
| `07/02 14…20…13` | `07/02` echoes | volume sync sweep (the app writes its UI level) |
| `0d/06` — | `0d/06 [00]` | settings query (beep) |
| `0d/08 [00 01 00 11 30 32 02]` | `0d/08 [00 00 00]` | date/time-like write, unresolved |
| `0d/0d` — | — | settings-channel probe (not the 9-byte disconnect) |
| `0d/2d` — | `0d/2d [01]` | auto power management state |
| `0d/33`, `0d/34`, `0d/36`, `0d/37`, `0d/39` | — | settings probes |
| `0c/00` — | `0c/00 [04 a0 00]` | device-info channel probe |
| `0c/01 [05 07]` | `0c/01` 100 bytes | device info: `P011`, `HomeAudio`, `PL7C`, `MICOM 230426A`, `US` |
| `0c/01 [07 07]` | `0c/01` 100 bytes | device info: `P011`, `HomeAudio`, `PL7`, `Main`, `20220421.1549A`, `US` |

Consequences for the protocol model:

- **Commands are read/write.** An empty payload, or a specific query sub-type,
  asks for current state; the reply repeats the same `(major, cmd)` and carries
  the state. The old table treated them as write-only.
- **`0x03` is a state query**, not "stop". `0x0C` is the speaker's inbound
  stop request to the app, not an outbound device command; the capture never
  sends `0x0C` on a device major.
- **`0x67` returns a 38-byte EQ block** when sent with a `[00]` payload;
  `0x1F` returns band/preset state. The PL7 did not answer an empty `0x67`
  payload, so `eq status` uses `[00]` (hardware 2026-10-25).
- **`0x48`, `0x49`, `0x47`, `0x5E` have query forms and status replies.**
- **Major `0x0C` is the device-info channel** (`0x00`, `0x01`); `0x0C/0x02` is
  the CDN progress poll seen in the code, a different command.
- **The `0d/16` version reply is reported, not normalized.** The reply is
  `0d/16 [00, major, minor]`; the same PL7 has reported minor `5`, `4` and `3`
  across sessions (2026-10-24/25). `status` prints what the speaker sends; do
  not use the last byte as a stable build identifier until the field is
  understood.
- **The app syncs volume on connect** (14→20→19→…→13). `xboom` deliberately
  does not: its only connect-time side effects remain keepalive + App Connect.
- The capture contains the handshake only; the later UI actions were cut off by
  the bugreport snapshot and are being captured separately.

The two capability blobs (`00/06`, `00/08`) are what `k6.a` parses to gate
features (`X4(...)`, `W4(...)`). Decoding them is the next step toward a real
per-model capability profile.

### UI actions confirmed — second snapshot

| Item | Value |
|---|---|
| File | `evidence/capture-ui-actions-2026-10-24.btsnoop` |
| SHA-256 | `42d99e8fb5f8b1e64a68fee686d923b77d5f53160cb413ddadc180a0ad34f155` |
| Window | 2026-10-24 22:48:47Z .. 23:24:24Z |
| Records | 2532, 95 AT frames |

The app was driven through its UI (volume slider, equalizer presets) while the
snoop log was running. Observed frames:

| Action | App sent | Speaker replied |
|---|---|---|
| Equalizer → Standard | `07/1F` `[00 02]` | `07/1F` `[00 02]` |
| Equalizer → SOUND BOOST | `07/1F` `[00 88]` | `07/1F` `[00 88]` |
| Equalizer → Custom | `07/1F` `[00 91]` | `07/1F` `[00 91]` |
| Volume slider → 15 | `07/02` `[1E 0F]` | `07/02` `[1E 0F]` |

Consequences:

- **The CLI's builders are byte-identical to the app for volume and EQ preset
  selection.** `volume 15` produces `41 54 07 02 02 1e 0f d1`;
  `eq preset 0x91` produces `41 54 07 1f 02 00 91 …`.
- **EQ presets are raw IDs, not ordinal indices**: Standard `0x02`, SOUND BOOST
  `0x88`, Custom `0x91`. Keep `eq preset <byte>` as the interface; do not map
  names without a capability/list query.
- **`07/1F [0, N]` selects; it is not a read.** During hardware verification
  `[00 02]` changed the preset to Standard, and the reply echoed `[00 02]`. An
  early `status --full` sent it as a "query" and had to restore Custom
  afterwards. The EQ state block is `07/67`; use that for reads. The app's
  startup sends `[00 02]` and then receives `[00 91]`, which is still not fully
  explained; do not treat either byte as a readback until a capture with a
  known preset proves it.
- The app emitted the volume frame twice at the RFCOMM layer (two UIH control
  bytes, same AT payload). Capture summaries should deduplicate identical
  consecutive frames when counting app intent, but the wire really carries two
  frames.
- The PL7 answered only some settings probes (`0d/06`, `0d/08`, `0d/2d`) and
  ignored others (`0d/33`, `0d/34`, `0d/36`, `0d/37`, `0d/39`). Treat a missing
  reply as "unsupported on this model", not as a transport failure.

### Hardware verification of the CLI — 2026-10-24/25

Linux host, BlueZ, RFCOMM channel 1 (the phone app stayed on channel 2). Every
frame below was sent by `xboom` and observed on the PL7:

| Command | Frame sent | Reply |
|---|---|---|
| `volume 15` | `41 54 07 02 02 1e 0f d1` | `07/02 [1e 0f]` |
| `volume up` | state query `07/03`, then `41 54 07 02 02 1e 10 d0` | block `ff001e0f…`, echo `[1e 10]` |
| `eq preset 0x02` | `41 54 07 1f 02 00 02 fc` | `07/1f [00 02]` |
| `eq preset 0x91` | `41 54 07 1f 02 00 91 6d` | `07/1f [00 91]` |
| `eq status` | `41 54 07 67 01 00 ff` | `07/67` 38-byte block; an empty `07/67` payload got no reply |
| `send 0x0d 0x06` | `41 54 0d 06 00 00` | `0d/06 [00]` |
| `settings beep off` | `41 54 0d 06 01 00 ff` | `0d/06 [00]` |
| `send 0x0d 0x2d` | `41 54 0d 2d 00 00` | `0d/2d [01]` |
| `settings auto-power-management on` | `41 54 0d 2d 01 01 fe` | `0d/2d [01]` |
| `lighting theme 16` | `41 54 07 49 02 00 10 ee` | `07/49 [00 10]` |
| `lighting theme forest` | `41 54 07 49 02 00 14 ea` | `07/49 [00 14]` |
| `lighting theme jellybean` | `41 54 07 49 02 00 1a e4` | `07/49 [00 1a]` |
| `lighting jellybean sour-lemon` | `41 54 07 49 02 00 1a e4`, `41 54 07 49 04 07 00 00 16 df` | `07/49 [00 1a]`, `07/49 [07 00 00 16]` |
| `lighting jellybean sour-lemon --speed fast --beat on` | `41 54 07 49 04 07 02 01 16 dc` | `07/49 [07 02 01 16]` |
| `lighting theme party --beat on` | `41 54 07 49 02 00 10 ee`, `41 54 07 49 02 03 01 fa` | `07/49 [00 10]`, `07/49 [03 16]` |
| `lighting supported` | `41 54 07 49 01 02 fd`, `41 54 07 49 01 05 fa`, `41 54 07 69 01 00 ff`, `41 54 07 69 01 02 fd` | `[02 10 13 14 1a 00]`, `[05 1a 06 14..19]`, no mood reply |
| `lighting mood party` | `41 54 07 69 02 01 03 fa` | none |
| `lighting party on` | mood frame, then `41 54 07 6e 03 03 01 01 f8` | none |
| `sleep 255` | `41 54 0d 14 02 01 ff fe` | none |
| `sleep 0` | `41 54 0d 14 02 00 00 fe` | none |

Conclusions:

- The **settings channel (major 0x0D) works from a third-party client** for the
  commands the model implements. A query is the same frame with an empty
  payload; the reply is one byte.
- The **sleep timer is accepted silently**; no state reply was observed, so its
  effect is still unverified. It was set to 255 min and immediately cancelled.
- **Lighting has two selectors:** `0x49 [0, theme]` selects the LED pattern;
  `0x69 [1, mood]` selects the mood that colour/brightness/strobe frames
  address. The PL7 advertises only themes 0/16/19/20/26 and answers neither
  mood query; the mood/colour writes were silent. Do not reuse the old
  `0x3/0x4` values as themes, and do not expose My Style where theme 23 is not
  advertised.
- **Volume and EQ writes are byte-identical to the app**, confirmed by capture
  and by hardware echo.
- **SPP transport is not an audio control.** With Firefox playing to the PL7
  over A2DP, sending `07/0A`, `07/0B` and `07/0C` left the source playing
  (`playerctl status` stayed `Playing`). `xboom stop` now pauses the host
  player through MPRIS/PipeWire; the `07/0B` display frame is available only
  through raw `send`, and `07/0C` is never an outbound command.
- **Ack loop found and fixed:** before the fix, each App Connect ack triggered
  an immediate repeat; one 1.5 s session produced 104 acks. `Session` now acks
  at most once per 5 s (`AUTH_ACK_INTERVAL`).



Enable **Developer options → Bluetooth HCI snoop log**, exercise the app, then
pull `btsnoop_hci.log` (root, or `adb bugreport` on newer Androids). Open in
Wireshark, filter `btl2cap`/`rfcomm`, and every SPP frame appears as
`41 54 …` — that turns the partial table above into an exact map for your
model in one session.

## Authority / limits

- Static reconstruction unless a row is marked **observed**; runtime
  confirmation covers only the frames listed under hardware verification.
- Command semantics marked by call-site context are inferences from names,
  enums and surrounding UI code; the byte layout is code-level fact.
- Model id (major) must be learned per device; 0xFF is the app's own default
  before identification.
- SPP carries speaker settings and display notifications, not A2DP transport.
  Host playback is controlled through MPRIS/PipeWire (`playerctl`); phone
  playback can only be stopped on the phone itself.
- Firmware transfer and factory reset were not exercised and should not be
  sent casually.
