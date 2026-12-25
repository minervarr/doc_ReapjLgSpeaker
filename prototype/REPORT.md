# LG XBOOM — static APK analysis

Target: `lg.xapk` (APK bundle) · `com.lge.media.lgxboom` 1.12.41 (versionCode 11241)
Status: static analysis plus runtime verification on an LG-PL7 (fw reported 0.10.5 at capture),
including two HCI captures and a working CLI. No APK code was executed.
Decompilation closed 2026-10-31: this evidence set is final; the app is not analysed further.
Date: 2026-10-23, runtime update 2026-10-24, closure 2026-10-31

## Method

REA 6.7.0 (`npx rea-agents@latest`) over a caller-supplied JADX headless engine
0.7.1 (`6e5eacf5…73ff75`). JDK 17.0.20.1. Everything lives under this directory:

```
.tools/     node 24.18.0 + jadx jar + env.sh    (toolchain, not target data)
work/       4 APKs + manifest.json extracted from lg.xapk
evidence/   raw CLI JSON (one file per call) + AndroidManifest.xml + signatures.txt
```

Reproduce with `. ./.tools/env.sh` from this directory.

## Artifact

| Item | Value |
|---|---|
| `lg.xapk` SHA-256 | `78c8fefd845ff4e1b040d72100fd13a68a5f1c746e1c22e1a7335a4358b0037c` |
| XAPK format | v2, 6 members, all stored, no OBB |
| base | `com.lge.media.lgxboom.apk` 22.8 MB, SHA-256 `0b600ac5…8f573d`, 2 dex (10.4 MB), 1850 `res/`, 12 `assets/`, 0 native libs |
| `config.armeabi_v7a` | 131 KB, SHA-256 `31530c07…41d035`, 3 native libs |
| `config.en` | 82 KB strings only |
| `config.mdpi` | 10.7 MB, 1553 `res/` entries |
| min/target SDK | 23 / 36 |
| Declared permissions | 28, identical in `manifest.json` and the base manifest |

All code is in the base APK; the splits carry only resources and native
libraries. Base-only decompilation therefore covers every class.

## Signature (apksigner 0.9, Android build-tools 36.0.0)

All four APKs verify with v1 + v2 + v3 (no v3.1, no v4), one signer, identical
certificate:

- DN `CN=mediasw1, O=LGE, C=ko`, RSA **1024-bit**
- certificate SHA-256 `0d8b7184066abd54f83b5489ccf340817c54f683690d42c0949234bd622f7ec1`
- Google Play **Source Stamp** present on all four; stamp timestamp 2026-10-13T07:48:29Z

Observed: the set is internally consistent and unmodified since signing.
Not established: that this certificate is the genuine LG distribution key — no
known-good fingerprint was compared. `META-INF/*.version` warnings are normal
bundletool artifacts.

## Manifest surface

Application `com.lge.media.lgxboom.MediaApplication`; `largeHeap`,
`requestLegacyExternalStorage`, `preserveLegacyExternalStorage`, no
`debuggable`, no `usesCleartextTraffic`, no `networkSecurityConfig`,
`allowBackup=false`.

Exported components (everything else is non-exported under targetSdk 36):

| Component | Filters | Permission |
|---|---|---|
| `FirstHomeActivity` | MAIN/LAUNCHER | — |
| `MediaActionReceiver` | MEDIA_BUTTON, AUDIO_BECOMING_NOISY, NFC TAG_DISCOVERED | — |
| `A2dpConnectStateReceiver` | A2DP CONNECTION_STATE_CHANGED | — |
| `AppConnectNotificationListenerService` | NotificationListenerService | `BIND_NOTIFICATION_LISTENER_SERVICE` |

The three unprotected receivers listen to broadcasts that only the system
normally sends. `PlaybackService`, `BTControllerService` and
`BleSeamlessService` are non-exported and carry no custom permission.

`<queries>` contains a malformed action `android.android.intent.action.VIEW`
(LG typo); it does not match anything.

## Code layout

6464 top-level classes; 215 are `com.lge.media.lgxboom.*`, the rest are
libraries: Google/Firebase/Play (928 + 319 SimpleXML + okhttp/retrofit/Gson,
Room, WorkManager, Tink, RxJava, `top.defaults` color picker,
`com.coremedia`/`com.googlecode` media/audio helpers, `com.j256` ORM).

Own subpackages: `home` 56, `widget` 25, `device` 17, `playlists` 14,
`settings` 12, `playback` 10, `ultragear` 8, `lgalamp` 7, `laboratory` 6,
`onetouchmode` 6, `bluetooth` 4, `security` 2. Much of the app-level code is
R8-obfuscated into one- and two-character class names (`o8.c`, `j6.a`, `eb.b`…).

## Native libraries (armeabi-v7a only)

| Library | Size | Purpose (observed JNI exports) |
|---|---|---|
| `libmp3lame.so` | 172 KB | LAME MP3 encoder (`com.uraroji.garage.android.lame.SimpleLame`) |
| `libpl_droidsonroids_gif.so` | 30 KB | `pl.droidsonroids.gif` frame renderer |
| `libsupport.so` | 3.7 KB | `Java_com_lge_media_lgxboom_security_SecurityHelper_getDecrypted` |

Built with clang 19/21 NDK toolchains. `libsupport.so` is the only
LG-specific native code and it is 3.7 KB: a key/splitter helper, not an engine.

## Finding: runtime-decrypted configuration

`com.lge.media.lgxboom.security.SecurityHelper` exposes
`getDecrypted(String[]) : String` as a **native** method (`native_method`
marker, no Java body). Its only caller is obfuscated class `o8.c`, which holds
two static arrays of three Base64 blobs each (`o8.c.<clinit>`, smali-only
because the values are inlined into field initializers).

Non-native companion `SecurityHelper.c(String[], byte[], byte[], int)`:

1. Base64-decodes `encText[i]`;
2. interleaves `parent` and `seed` bytes in one of three orders (arg `i`);
3. `key = SHA-256(interleaved)`; `iv = key[0..16]`;
4. `AES/CBC/PKCS5Padding`, decrypt, UTF-8.

Those plaintexts are then used as request bodies: `o8.c$a.b()` posts
`LgAlampRequestAuthJsonHolder(getDecrypted(b), getDecrypted(c))` to
`https://lgalamp.com` (hardcoded base URL, Retrofit + Gson). `o8.c$a.c(...)`
uploads a multipart log bundle with `modelName`, `macAddress` (USER type only),
`empMbrId`, `appUniqueId`, `logType` and the log files themselves.

Interpretation: the app ships encrypted API credentials/identifiers and
decrypts them at runtime through native code. The Java half of the scheme is
fully recovered; the key material (`parent`, `seed`) is inside `libsupport.so`
and was not extracted or executed. Recovering the cleartext would require
analysing that `.so` (Ghidra/IDA) or running the native function — neither was
done.

## Endpoints present as plain dex strings

`https://lgalamp.com` (Retrofit base URL), `gscs.lge.com/gscs/gateway/thinq/1.0/ManualList/`,
`acdnus.lge.com/servlet/CdnCheckBEInfoCmd.cbec`,
`CdnSWDownload{Start,End}LogCmd.{swd,ewd}` (speaker firmware CDN check/log),
`kr.m.lgaccount.com/customer/privacy`, ~73 `www.lg.com/.../manuals` locale URLs,
Firebase Analytics/Messaging, Google Ads. Strings are raw observations from
`classes*.dex`; which are reachable at runtime is unknown.

Scope: this list is a static observation, not a work item. Telemetry, analytics,
advertising, account and cloud paths are permanently out of scope; the project
uses an offline equivalent where the app depends on a service. See `AGENTS.md`.

## Assets

`Cinema.json`, `Custom.json`, `DTS_Headphone_X.json`, `HealingTherapy.json`,
`SOUND_BOOST.json` (EQ/sound-mode presets), `sound_check.wav`, `tag.wav`,
`connection_success.wav`, two fonts, `dexopt` baseline profiles.

## UI

Screens, layouts, navigation and presentation are mapped in [UI.md](UI.md).
Decoded resources live in `work/apktool/` (apktool 3.0.3, `--no-src`; dex not
decoded). It is a static resource and flow map, not a runtime capture.

## Control protocol

The speaker-control protocol (Classic SPP RFCOMM, `AT`-framed commands) is
documented in [PROTOCOL.md](PROTOCOL.md). Client: [`xboom`](xboom) dispatches
to the one-shot CLI [`xboom_cli.py`](xboom_cli.py) or the menu
[`xboom.py`](xboom.py); `xboomctl.py` is the legacy one-shot interface. The
one-shot CLI and menu share [`xboom_session.py`](xboom_session.py), the framing
codec [`xboom_proto.py`](xboom_proto.py), the command atlas
[`xboom_atlas.py`](xboom_atlas.py), the host media bridge
[`xboom_media.py`](xboom_media.py) and the RFCOMM probe
[`xboom_link.py`](xboom_link.py); `xboomctl.py` keeps the raw legacy path.
Tests live in `tests/`.

Summary: the frame is `41 54 <model> <cmd> <len> <payload…> <chk>` with
checksum `-(len + sum(payload)) & 0xFF`. The device-channel major defaults to
**7** (`k6.a.f15443d`); settings, sleep and one-touch use a hardcoded major
**0x0D**; USB media uses `0x41`; the controller channel uses `0`. Commands are
read/write: an empty payload (or a query sub-type) asks for state, and the
reply repeats the same `(major, cmd)`. Volume is `0x02`. Transport is not a
device control: outbound `0x0A/0x0B` are playback-state notifications for the
speaker display, and `0x0C` is only the speaker's inbound stop request to the
app (`g6.l.D`). `xboom play|pause|stop` therefore controls the host media
player through MPRIS/PipeWire (`playerctl`); the raw SPP display frames remain
available through `send`/`raw`.

Verified on the PL7 on 2026-10-24: volume write **and readback** (`07/02` echo,
`07/03` state block), EQ preset select (`07/1F [00, preset]`; Standard `0x02`,
SOUND BOOST `0x88`, Custom `0x91`), settings `0x06`/`0x2D`, and LED theme
selection (`07/49 [0, 16]` → echo `[00 10]`). The sleep timer frames are
accepted silently, effect unverified. The App Connect `0x14` frame
must be acked at most once per 5 s: the speaker re-sends it after every ack.
On 2026-10-25, `xboom stop` paused a Firefox stream playing to the PL7 over
A2DP (`playerctl` changed from `Playing` to `Paused`), while the old SPP frames
by themselves had no effect on the source.

Lighting is split across two selectors: `0x49 [0, theme]` picks the LED
pattern (theme IDs `0` and `16..26`), while `0x69 [1, mood]` picks the mood
(`0..4`) that the colour, brightness, party-strobe and candle frames address in
their first payload byte. The old CLI treated that byte as a "zone" and
defaulted it to `0` (off), which is why the lighting commands appeared to do
nothing. The app filters both the theme picker and the per-theme controls by the
device-advertised lists: the PL7 reports themes 0/16/19/20/26 only, so it has
no My Style (23) and no mood path. Jellybean (26) is supported and takes
`0x49 [7, speed, beat, colour]` with colours 20..25 (`b7/h`); byte 2 is the
same BEAT LIGHTING toggle the app's Jellybean screen exposes. Party/Water/
Forest expose the app's touch/flicker frame `0x49 [3, on]` (`tabhost/f`).
The CLI now queries `0x49 [02]/[05]` and `0x69 [0]/[2]`, accepts only
advertised themes, offers `lighting jellybean <colour> --speed ... --beat ...`,
prompts for speed/beat in the interactive Jellybean flow, and lists the
device-advertised themes directly in the app order (Party, Water, Forest,
Jellybean, Off) with the current one marked. Jellybean's current speed, beat
and colour are read with `0x49 [7]` and used as prompt defaults; decoded
reply annotations show the same fields. Mood/My Style are refused on silence
instead of sending a no-op.

## Limits and unknowns (accepted; decompilation closed 2026-10-31)

These gaps are accepted. They are listed so they are not mistaken for pending
work; no further APK analysis will close them.

- Static analysis plus two HCI captures and hardware tests on one PL7; no APK
  code was executed.
- Captures cover the app's initialization handshake and volume/EQ UI actions.
  LED theme selection (party/forest/jellybean), the jellybean colour/beat write
  and the party touch/flicker frame were echoed on hardware; their visible
  result, brightness, mood, party strobe, candle, karaoke and one-touch were
  not visually verified. Transport was verified negatively: the SPP frames do
  not pause an A2DP source; host control through MPRIS was verified. Host
  transport needs an MPRIS player and the optional `playerctl` binary; phone
  playback must be controlled on the phone.
  My Style was echoed when forced but is not advertised by the PL7 and is not a
  supported path.
- The 38-byte EQ block and the 101/16-byte capability blobs are captured but
  not fully decoded. Lighting feature gating is modelled from the app's own
  `07/49 [02]` theme list, `07/49 [05]` colour lists and the `0x69 [0]/[2]`
  mood probe; other per-model features are not gated yet.
- Sleep-timer writes are accepted without a reply; the effect is unverified.
- Split-only resources (`config.mdpi`, `config.en`) were inventoried, not
  merged; JADX resolved resource IDs from the base only.
- Native `.so` internals are unexamined; the four JNI names are the entire
  observed native surface.
- Signature identity is self-consistent, not authenticated against a known LG key.
- `getDecrypted` plaintext, and therefore the real credential payloads, remain unknown.
- The three exported receivers were judged by manifest only; reachability
  depends on broadcast protection at runtime, which was not tested.

## Evidence index

| File | operation | Evidence ID |
|---|---|---|
| `package.json` | inspect_android_package | `ev_ceb490ec…c2ad1` |
| `classes.json` | search_android_classes (all 6464) | `ev_2369f4b8…1d1b5e` |
| `class-SecurityHelper.json` | inspect_android_class | `ev_c83ef3d4…605165` |
| `class-o8.c.json` | inspect_android_class | `ev_277e0076…307306` |
| `method-SecurityHelper-{getDecrypted,c,a}.json` | inspect_android_method | `ev_70c5a78e…`, `ev_57cfc045…`, `ev_2dc0bf24…` |
| `method-o8.c-<clinit>.json` | inspect_android_method (smali) | `ev_fc44ab16…79abcb` |
| `method-o8.c.a-{a,b,c}.json` | inspect_android_method | `ev_e889e8f8…`, `ev_7b7ef1a2…`, `ev_4b8b14df…` |
| `refs-SecurityHelper.json`, `refs-o8.c-{a,b}.json` | trace_android_references | `ev_bdf892ec…`, `ev_c8381f1e…`, `ev_bab52940…` |
| `method-MediaApplication-onCreate.json` | inspect_android_method | `ev_adac0ace…` |
| `capture-ui-session-2026-10-24.btsnoop` | HCI capture, app handshake | `04573706…a6239c` |
| `capture-ui-actions-2026-10-24.btsnoop` | HCI capture, volume/EQ UI actions | `42d99e8f…34f155` |

Full digests are in each JSON's `evidence_id` field; `subject.digest.sha256`
binds every record to the APK bytes analysed.
