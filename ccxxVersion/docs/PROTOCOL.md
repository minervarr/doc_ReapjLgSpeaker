# LG XBOOM SPP protocol — core notes

This is the protocol ledger for the C++ core. It is deliberately smaller than
`../prototype/PROTOCOL.md`; that file remains the full analysis. Claims here
carry an evidence level:

- **observed** — seen on the LG-PL7 or in a btsnoop capture;
- **derived** — computed from observed bytes (checksum, parsed fields);
- **inferred** — reconstructed from the decompiled app.

The core does not send firmware or factory-reset frames. The command atlas in
`src/atlas.cpp` is the machine-readable table.

## Frame

```
offset 0   'A' 0x41
offset 1   'T' 0x54
offset 2   model id / major
offset 3   command / minor
offset 4   payload length N
offset 5.. payload[N]
offset 5+N checksum
total length = 6 + N
checksum = (-(N + sum(payload))) & 0xFF
```

The parser resynchronizes on `41 54`, waits for the declared length and returns
bad-checksum frames with `checksum_ok == false`. A bad frame is not used for
session learning or automatic actions. This is a deliberate hardening over the
Python prototype, which learned from parsed frames even when the checksum
failed; see `PORTING.md`.

## Direction is a separate namespace

The same command byte means different things inbound and outbound:

| Byte | Outbound | Inbound |
|---|---|---|
| `0x0A` | display notification: playing | play request from the speaker |
| `0x0B` | display notification: paused | pause request, or keepalive reply when major 0 and payload `[07]` |
| `0x0C` | never sent | stop request from the speaker |
| `0x14` | sleep timer (major 0x0D) or App Connect ack (major 0) | App Connect request (major 0) |
| `0x16` | query | query reply |

Do not copy the outbound table into inbound labels.

## Major channels

| Major | Role |
|---|---|
| device (`k6.a.y1()`, default **7**) | volume, transport display, lighting, EQ, DJ, karaoke |
| `0x0D` | settings, sleep timer, one-touch, healing colour; hardcoded by the app |
| `0x41` | USB media browsing/playback |
| `0x00` | keepalive, query, App Connect ack, disconnect |
| `0x0E` | firmware transfer |
| `0x0C` | device-info channel; `0x0C/0x02` is a CDN progress poll |

The major is per channel, not global. A settings command sent with the device
major is not equivalent to the app's hardcoded `0x0D` frame.

## Session behavior

### Connection

The app sends a keepalive every three seconds:

```
41 54 00 0b 00 00
```

The PL7 replies:

```
41 54 00 0b 01 07 f8
```

`Session::poll()` returns a keepalive when due; the first call is immediate.
`SessionRunner` sends it on the timer thread.

### App Connect

The speaker sends:

```
41 54 00 14 06 <mac0..mac5> <chk>
```

The client acknowledges with:

```
41 54 00 14 07 01 <mac0..mac5> <chk>
```

The speaker re-sends the request immediately after every ack. The session
rate-limits acks to one per configured interval (default 5 s). Acking every
repeat creates a tight loop (observed: 104 acks in 1.5 s).

### Queries and read/write commands

Commands are read/write. An empty payload or a query sub-type asks for state;
the reply repeats the same `(major, cmd)`.

The app's connection sequence includes:

| Query | Reply |
|---|---|
| `00/16` | `00/16 [00]` |
| `0D/16` | `0D/16 [00, major, minor]` |
| `07/03` | 17-byte state block |
| `07/67 [00]` | 38-byte EQ block |
| `07/48` | dual-play block |
| `07/49 [02]` | supported theme list |
| `07/49 [05]` | supported colour list |
| `07/49` | current theme `[00, theme]` |
| `07/69 [00]` / `[02]` | mood status/list, if supported |

`Session::build_full_query()` returns this sequence. It sends no write.

### Volume

```
41 54 <model> 02 02 <state> <level> <chk>
```

The PL7 accepts level 0..30. Other models may use 0..100; `SessionConfig`
carries `volume_max`. The state byte is learned from inbound `0x02` or from the
`0x03` block; the PL7 reports `0x1E`.

The speaker echoes `07/02 [state, level]`, and the `07/03` state block carries
the level at byte `[3]` when the block starts `FF 00`. Do not invent a level if
the model never reports one.

### Lighting

Two selectors, easily confused:

| Selector | Command | Meaning |
|---|---|---|
| LED theme | `0x49 [0, theme]` | visible pattern; IDs 0 and 16..26 |
| lighting mood | `0x69 [1, mood]` | colour group for `0x6D/0x6E/0x73`; 0..4 |

The PL7 advertises themes `0/16/19/20/26` and colours 20..25 for theme 26
(Jellybean). It does **not** advertise theme 23 (My Style) and does not answer
the mood probe.

Jellybean uses `0x49 [7, speed, beat, colour]`; speed 1 slow, 0 moderate, 2
fast; colour is a device ID 20..25. Party/Water/Forest beat uses
`0x49 [3, on]`.

The first byte of `0x6D/0x6E/0x73` is the **mood**, not a zone and not a theme.
A colour/strobe frame addressed to mood 0 is expected to be ignored.

### EQ

`0x1F [00, preset]` **selects** a preset; it is not a read. Read the state with
`0x67 [00]`. The PL7 preset IDs observed are Standard `0x02`, SOUND BOOST
`0x88`, Custom `0x91`.

The 38-byte EQ block is captured but not fully decoded. `SessionState` keeps it
raw.

### Transport

`0x0A` and `0x0B` outbound are display notifications for the app's own player,
not A2DP controls. `0x0C` is inbound-only. On Linux, control host playback
through MPRIS/`playerctl`; that is outside this core. Raw display frames remain
available through `build_command()`.

## Observed PL7 facts

| Fact | Value |
|---|---|
| RFCOMM channels that speak AT | 1 and 2 |
| Channels that open but answer `ff 55 ...` | 4 and 13 |
| Working device major | `0x07` |
| Volume | `07/02`, level 0..30 |
| State byte | `0x1E`, learned from inbound `0x02` |
| Keepalive | `00/0B` every 3 s |
| Query | `00/16`; with major 7 returns `0D/16 [00, 0a, 05]` |
| Firmware reported | `0.10.5`, later sessions reported `0.10.4` / `0.10.3` |
| LED themes | `0, 16, 19, 20, 26` |
| Jellybean colours | `20..25` |

The firmware minor is reported, not normalized. Do not treat the last byte as
a stable build identifier.

## Unknowns

These are not modelled as facts:

- the 38-byte EQ block field layout;
- the 101-byte and 16-byte capability blobs (`00/06`, `00/08`);
- the full inbound map in `g6.l.D/E/F` (the 10k-instruction handlers);
- model-byte learning (`k6.a.da`, `g6.l.J`);
- visible effects of mood/colour/brightness, party strobe, candle, karaoke and
  one-touch on the PL7;
- firmware transfer and factory reset behavior.

The core keeps raw bytes where decoding is incomplete. Do not add speculative
field names or decoders.

## Safety

- Firmware transfer (`0x0E`) and factory/reset (`0x46 [1,0,0]`) are metadata
  only. `risk_of()` exists so applications can gate them.
- No command is sent automatically except keepalive and the rate-limited App
  Connect ack.
- The Linux example sends only read-only queries after the handshake.
