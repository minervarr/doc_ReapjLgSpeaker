# LG XBOOM app — UI structure, scenarios and presentation

Target: `com.lge.media.lgxboom` 1.12.41 (base APK SHA-256
`0b600ac5eafebc260dfd92b80ae0391b1fa72ed7ff3a5f53f5bfee80bb8f573d`).
Status: static reconstruction from decoded resources plus the frozen JADX
source tree. No APK was executed, no UI was driven, no screenshot was taken.
Date: 2026-10-31.

## How this was produced

```sh
cd LG_DECOMP/prototype
apktool d --no-src -f -o work/apktool work/com.lge.media.lgxboom.apk
```

- `apktool` 3.0.3, Java 17.0.20.1. `--no-src` skips smali; the dex files are
  not decoded.
- Decoded resources: `work/apktool/res/`, manifest: `work/apktool/AndroidManifest.xml`.
- Navigation and class names come from the frozen JADX 1.5.1 tree in
  `work/jadx/sources/`, which is read-only.
- **Observed** here means a decoded resource file or a manifest declaration.
  **Inferred** means a flow reconstructed from decompiled code. Nothing is
  runtime-verified.

Split resources (`config.mdpi`, `config.en`) are not merged. Some references
are therefore unresolved in the decoded tree (`ResReference` warnings during
decode), and a few drawables resolve to `@null`. Layout structure and IDs are
not affected.

## At a glance

| Item | Count |
|---|---|
| Activities in the manifest | 13 (12 app, 1 Google Play Core dialog) |
| Base layouts (`res/layout`) | 437 |
| Landscape layouts (`res/layout-land`) | 32 |
| `fragment_*` layouts | 95 |
| `dialog_*` layouts | 38 |
| `coach_mark_*` layouts | 25 |
| `ultra_gear_*` layouts | 10 |
| `activity_*` layouts | 6 |
| `item_*` row layouts | 112 (app and library) |
| Strings / styles / colors / dimens | 1834 / 864 / 262 / 669 |
| Animation resources | 43 `anim/`, 26 `animator/` |
| Drawables (base `res/drawable/`) / color state lists | 484 / 111 |
| Assets | 5 EQ JSON presets, 3 WAV cues, 2 fonts, dexopt profiles |

Counts are from the merged resource tree and include library resources; the
fragment/dialog/activity/item families are app layouts unless noted.

The app is not a single-activity app. It has a small home shell plus one
generic feature host (`NormalActivity`) that routes 87 destinations through a
serializable enum extra.

## 1. Application shells

| Activity | Layout | Theme | Role |
|---|---|---|---|
| `home.firsthome.FirstHomeActivity` | `activity_no_title` | `Theme.XBoom.Splash` → `Theme.XBoom.FirstHome` | launcher, first-run and connect screen |
| `MainActivity` | `activity_home` | `Theme.XBoom.Home` (set in `onCreate`) | connected/no-device home shell |
| `normal.NormalActivity` | `activity_normal` | `Theme.XBoom.White` | generic feature screen with title bar and container |
| `normal.NormalBlackActivity` | `activity_normal_black` | `Theme.XBoom.Black` (set in `onCreate`) | dark feature screen |
| `device.multijukebox.MultiJukeBoxActivity` | inherits `activity_normal` | White | multi-jukebox host, extends `NormalActivity` |
| `musiclibraryadd.MusicLibraryAddActivity` | inherits `activity_normal` | White | add-to-library host, extends `NormalActivity` |
| `playlists.nowplaying.NowPlayingListActivity` | inherits `activity_normal` | White | now-playing list, slide-up transition |
| `setup.SetupWelcomeActivity` | `activity_no_title` | White | terms of use, finishes when already accepted |
| `home.connectionguide.ConnectionGuideActivity` | `activity_no_title` | `Theme.XBoom.ConnectGuide` | three-page connection guide |
| `permission.PermissionRequestActivity` | `activity_no_title` | White | runtime permission flow, routed by type |
| `device.djmode.DjModeActivity` | `activity_dj_mode` | `Theme.XBoom.DjMode` | DJ pad screen |
| `device.djmode.DjModeMixOnActivity` | `activity_no_title` | `Theme.XBoom.Black`, landscape | DJ mix-on screen |
| `com.google.android.play.core...PlayCoreDialogWrapperActivity` | library | `Theme.PlayCore.Transparent` | Play Core, not app UI |

`activity_lg_login.xml` exists in resources, but no activity in the manifest
declares it. Its name and the `lgalamp.com` endpoint put it in the excluded
account surface; it was not mapped.

## 2. Entry and onboarding flow

Inferred from `FirstHomeActivity`, `a8.i` (FirstHomeFragment), `MainActivity`
and the intents in those classes:

```
Launcher
  FirstHomeActivity  (Theme.XBoom.Splash → FirstHome)
    └─ FirstHomeFragment  (fragment_first_home)
         ├─ terms not accepted → SetupWelcomeActivity
         │                         └─ TermsOfUseFragment (fragment_terms_of_use)
         ├─ missing permissions → PermissionRequestActivity
         │                         └─ fragment chosen by permission type
         ├─ connection help     → ConnectionGuideActivity
         │                         └─ ConnectionGuideFragment
         │                              view pager: fragment_connect_guide_1..3
         ├─ Bluetooth enable request (system dialog)
         └─ connected           → MainActivity

MainActivity (Theme.XBoom.Home, activity_home)
  ├─ connected / eligible → HomeFragment           (l7.d0, fragment_home)
  └─ no device / blocked  → HomeNoDeviceFragment   (nodeviceconnected.g,
                                                    fragment_home_no_device_connected)
```

Notes:

- `SetupWelcomeActivity` reads the `terms_of_use` preference and immediately
  finishes when it is already set.
- `PermissionRequestActivity` reads a serializable `key_permission_type` and
  selects one of four permission fragments.
- `ConnectionGuideActivity` is a three-page `ViewPager` (`fragment_connect_guide`
  plus `_1`, `_2`, `_3`).
- `MainActivity` chooses the home fragment from the controller state and
  feature flags, not from a saved route.

## 3. Navigation model

### Feature host

`NormalActivity` is the feature host. `l1.startNormalActivity(b9.h.X)` builds an
`Intent` with:

```
normal_activity_fragment_type = b9.h.<DESTINATION>
```

`NormalActivity.onCreate` switches on that enum, creates the fragment, and
replaces the `@id/container` content of `activity_normal`:

```
p().m().o(C0375R.id.container, fragment, "<FragmentTag>").h()
```

- `b9.h` has **92** destination constants; `NormalActivity` routes **87**.
  `DJ_MODE`, `DJ_MIX`, `CONNECT_HELP`, `CONNECT_HELP_ROOT` and
  `FOLDER_TRACKS_ADD` are handled outside this switch (dedicated DJ activities,
  the connection guide, and the add-to-playlist flow).
- The same destination can be reached from several places; device capability
  checks (`v0().W4(n)`, `v0().X4(n)`) and the UltraGear model branch change
  which fragment is created.
- Fragment identity is the runtime tag passed to the transaction, not a
  Navigation Component route. There is no `res/navigation/` graph.
- `NormalBlackActivity` reuses the same routing with `activity_normal_black`
  and the black theme.
- `MultiJukeBoxActivity`, `MusicLibraryAddActivity` and
  `NowPlayingListActivity` extend `NormalActivity` and inherit the routing.
- Back navigation is the title-bar `@id/imageButton_back`. Activity transitions
  use `slide_in_right`/`slide_out_left` on entry and the reverse on exit;
  `NowPlayingListActivity` uses a vertical slide.

### Title bar

`activity_normal.xml` is a `LinearLayout` with:

- `@id/layout_title` — 56 dp title bar, `TitleStyle.Layout`;
- `@id/imageButton_back` — back;
- `@id/imageView_function_icon` — optional feature icon;
- `@id/textView_title` — title, `TitleStyle.TitleText`;
- `@id/progress_loading`;
- right-side actions, all `gone` by default: `imageButton_user_eq`,
  `imageButton_info`, `imageButton_exit`, `imageButton_add`,
  `imageButton_edit`, `imageButton_more`, `imageButton_scan`,
  `imageButton_palette`, `imageButton_slider`, `imageButton_init`,
  `imageButton_edit_mode_add`, `imageButton_edit_mode_delete`,
  `button_edit_mode_done`;
- `@id/container` — the fragment content.

Each feature fragment shows only the actions it needs.

### Dedicated activities

- `DjModeActivity` — `activity_dj_mode`, DJ theme, hosts `DjModeFragment`.
- `DjModeMixOnActivity` — `activity_no_title`, black theme, forced landscape,
  hosts `DjModeMixOnFragment`.
- `NowPlayingListActivity` — inherits `activity_normal`, vertical transition.
- `MultiJukeBoxActivity` and `MusicLibraryAddActivity` — inherit `NormalActivity`.

## 4. Home

### Connected home

`l7.d0` inflates `fragment_home`. The layout is a vertical
`LinearLayout` (`@id/layout_home`, `@color/home_bg`) containing:

- optional notification card (`cardView_home_notification`) with title, body
  and dismiss button;
- optional new-function card (`cardView_home_new_function`);
- speaker header: `textView_speaker_name`, `imageButton_power_off`;
- speaker image area: `imageView_speaker`, plus separate landscape/portrait
  variants and a loading spinner;
- battery block (`layout_battery`, `imageView_battery`, `textView_battery`);
- function area (`layout_function`, `imageView_function`,
  `imageView_function_handle`);
- input indicators (`headphone_container`, `microphone_container`);
- wireless party link row (`layout_wireless_party_link`,
  `imageView_wireless_party_link_state`);
- UltraGear home block (`layout_ug_home`).

Feature cards use the `item_home_additional_*` row layouts: volume, EQ,
lighting control, stage lighting, mood, player, radio, USB player, software
update, manual download, one-touch, laboratory, healing therapy, tip, etc.

### No-device home

`nodeviceconnected.g` inflates `fragment_home_no_device_connected`:

- connect button (`button_connect`);
- last connected device card (`layout_last_connected_device`);
- connection guide (`imageButton_connection_guide`);
- additional-item list (`recycler_view_additional`);
- notification card;
- speaker image and name.

The home shell itself (`activity_home.xml`) adds the logo/title row, a
`HomeScrollView` (`com.lge.media.lgxboom.widget.HomeScrollView`) with the
`@id/container` frame, and a bottom toast bar
(`layout_bottom_toast`, `textView_eq_description`).

## 5. Screen catalog

The full 87-entry destination map is in Appendix A. The feature families:

### Lighting

- `LIGHTING_EFFECT` → `DeviceLightingEffectFragment` → `fragment_lighting_effect`
  — a `RecyclerView` of effect tabs plus a flashlight-sync switch.
- Effect pages: `fragment_lighting_effect_party` (also the shared
  party/water/forest page), `_jellybean`, `_mystyle`, `_rhythm`, `_cityglow`,
  `_frame_animation`, `_off`.
- `LIGHTING` and `ULTRA_GEAR_PALETTE` → `LightFragment` →
  `fragment_ultra_gear_pallette` (shared palette screen).
- `LED_DISPLAY` → `LEDDisplayFragment` → `fragment_common_list`.
- Related: `LIGHTING_STORY` (`fragment_lighting_story`),
  `MOOD_EDIT` (`fragment_mood_edit`), `WOOFER_LIGHTING_EDIT`
  (`fragment_woofer_lighting_edit`).

The lighting tab classes are in
`device/lightingeffect/theme/tabhost/`: `a` city glow, `d` frame animation,
`f` party (the `0x49 [3, on]` touch frame from PROTOCOL.md), `g` rhythm;
several siblings share the base `d` layout.

### Sound and EQ

- `SOUND_EFFECT` → `DeviceSoundEffectFragment` → `fragment_sound_effect`.
- `SOUND_CAPSULE` → `fragment_sound_capsule`.
- UltraGear EQ: `fragment_ultra_gear_equalizer_wing` and
  `fragment_ultra_gear_equalizer_edit_wing`.
- EQ dialogs: `dialog_usereq`, `dialog_usereq_detail_graph`,
  `dialog_multi_band_user_eq`, `dialog_edit_eq_name_ultra_gear`.
- Karaoke: `fragment_karaoke`.
- Recording/sampler: `fragment_recording`.

### Party, dual and multi play

- `WIRELESS_PARTY_LINK` → `fragment_group_play`.
- `DUAL_MODE` → `fragment_stereo_play_create`; `DUAL_MODE_MODIFY` →
  `fragment_stereo_play_modify`.
- `MULTI_MODE` → `fragment_multi_play`.
- `DUAL_PLAY` / `DUAL_PLAY_INFO` → `fragment_dual_play_setting` /
  `fragment_dual_play_guide`; the old pair uses the `_old_` layouts.
- `MULTI_PAIRING_MODE` → `fragment_multipairing`.
- DJ: `DjModeActivity` (`activity_dj_mode`) and `DjModeMixOnActivity`
  (landscape, black theme).

### Media and playlists

- `fragment_media_list` is the shared list for CD, folder, file, USB2 and
  all-files destinations (`CD_LIST`, `FOLDER_LIST`, `FILE_LIST`,
  `USB2_FOLDER_LIST`, `USB2_FILE_LIST`, `ALL_FILES`).
- `fragment_sticky_header_list_folder` for the folder browser
  (`MY_MUSIC_FILE`), with `header_sticky_header_list`.
- `fragment_user_playlist`, `fragment_now_playing_list`,
  `fragment_playback`.
- `fragment_manual_download_region_select` for manual content download.

### One-touch mode

`ONE_TOUCH_MODE` and its storage/battery variants use
`fragment_one_touch_mode_permission`; the rest use dedicated layouts:
`fragment_one_touch_mode_playlist`, `_songlist`, `_lighting`, `_lighting_all`,
`_lighting_each`, `_etc`, `_setting`. Sleep-timer variants reuse
`fragment_sleep_timer` and `fragment_sleep_timer_individual`.

### Dot animation

- `DOT_ANIMATION_MAIN_EDIT` → `fragment_dot_animation_list_edit`.
- `DOT_ANIMATION_EDIT` → `fragment_dot_animation_edit`.
- `DOT_ANIMATION_DRAW_EDIT` → `fragment_dot_animation_draw_edit`.
- `DOT_ANIMATION_STRING_INPUT` → `fragment_dot_animation_string_input`.
- Bottom sheets: `dialog_bottom_sheet_dot_picker`,
  `dialog_bottom_sheet_dot_preset`; item rows `dot_animation_emoji_item`,
  `item_dot_animation_*`.

### Laboratory and healing therapy

- `LABORATORY` → `fragment_laboratory`.
- `HEALING_THERAPY` → `fragment_healing_therapy_setting`, with
  `_first_page`, `_lighting_select`, `_music_select`, `_sleep_timer`,
  `_download`.

### Settings

- `APP_SETTING`, `DEVICE_SETTING` (and the direct-update/version variants) use
  `fragment_common_list` with `item_setting_*` rows.
- `SPEAKER_SETTING`, `LEVEL`, `DISTANCE`, `LED_DISPLAY`, `AUDIO_GUIDANCE`,
  `BLUETOOTH_AUTO_POWER_ON`, `FUNCTION_SELECT` also use the common list.
- `ALARM` → `fragment_alarm_setting`.
- `AUTO_MUSIC_PLAY` / distance / help pages.
- `TERMS_OF_USE`, `OPEN_SOURCE_LICENSE`, `MANUAL_DOWNLOAD_REGION_SELECT`.
- UltraGear settings: `fragment_ultra_gear_setting_help`,
  `_download_manual`, `_terms_of_use`, `_open_source`,
  `fragment_function_select_ultra_gear`, `fragment_ultra_gear_setting*`.
  The UltraGear settings fragment's `onCreateView` is not decompiled
  (`bb.s`), so its layout is not in the map.

### Dialogs

The app uses a small set of reusable dialog shells:

| Layout | Use |
|---|---|
| `dialog_common_title` | title + message + buttons |
| `dialog_common_content` | content-only dialog |
| `dialog_common_content_no_title` | content without title |
| `dialog_common_level_seekbar` | level slider |
| `dialog_common_list_radio_select_type` | single-choice list |
| `dialog_common_list_ug_radio_select_type` | UltraGear single-choice list |
| `dialog_common_listview_content` | list content |
| `custom_dialog`, `dialog_loading` | custom/loading |

Feature dialogs cover add-to-playlist, new playlist, sleep timer, firmware
version, update list, manual download, EQ editing, file send, FM signal,
multi-band user EQ, dot animation, one-touch exit/guide, and sampler pad
selection.

## 6. Scenarios

All flows below are **inferred** from static code unless noted.

### First run

1. `FirstHomeActivity` starts with the splash theme.
2. `FirstHomeFragment` checks `terms_of_use`; if false, opens
   `SetupWelcomeActivity` and shows `fragment_terms_of_use`.
3. The connect action checks runtime permissions and opens
   `PermissionRequestActivity` when needed.
4. A Bluetooth-enable system dialog is requested if the adapter is off.
5. The connection-help link opens `ConnectionGuideActivity` (three pages:
   `fragment_connect_guide_1..3`).
6. After a successful connection the app opens `MainActivity`.

### Home

- If the controller reports a connected/eligible device, `MainActivity` shows
  `HomeFragment` (`fragment_home`).
- Otherwise, or when a feature flag blocks the normal home, it shows
  `HomeNoDeviceFragment` and the connect card.
- The ThinQ notification path opens `NormalActivity` with
  `THINQ_NOTIFICATION`.

### Entering a feature

1. A home card or settings row calls `startNormalActivity(b9.h.X)`.
2. `NormalActivity` receives the enum, creates the fragment, and replaces
   `@id/container` with the runtime tag.
3. The title bar is configured for that screen (title, visible actions,
   progress).
4. Back returns to the previous activity; the entry/exit slide animations run.

### Lighting

1. `LIGHTING_EFFECT` opens the effect list (`fragment_lighting_effect`).
2. The list is a `RecyclerView` of advertised effects; the flashlight-sync
   switch is a separate control.
3. Selecting an effect opens its page (party/water/forest share the party
   layout; jellybean, my-style, rhythm, city glow and frame animation have
   their own).
4. Coach marks (`coach_mark_lighting_center`, `_bottom`,
   `coach_mark_booming_light`, `coach_mark_skip`) explain the controls on
   first use.
5. Feature availability is gated by device capability flags; unsupported
   effects are not offered. The wire frames are in `PROTOCOL.md`.

### Sound / EQ

1. `SOUND_EFFECT` opens `fragment_sound_effect`.
2. Preset and user-EQ rows open the EQ dialogs.
3. UltraGear models use the `fragment_ultra_gear_equalizer*` pages and the
   `ultra_gear_*` dialog variants.

### One-touch

`ONE_TOUCH_MODE` opens the init/permission page; the mode editor is a chain of
dedicated pages (storage, battery, playlist, song list, lighting all/each,
etc.). The `OneTouchModeInfo` enum is the selection model.

### Dot animation

`DOT_ANIMATION_MAIN_EDIT` lists saved animations; edit opens the text page
(`_edit`), the string input page, or the draw editor (`_draw_edit`). The
draw editor adds custom views (`DotAnimationDrawView`) and tool/picker bottom
sheets.

### DJ

`DjModeActivity` is a dedicated full-screen pad UI (`activity_dj_mode`);
`DjModeMixOnActivity` is landscape and uses the black theme. Both carry coach
marks (`coach_mark_djpro_pad`, `_scratch`, `_tempo`, `_crossfader`,
`_echo`, `_fxsound`, `_vocal_effects`, `_voicecanceler`, `_djsharing`).

### Playback

`PLAYER` opens `fragment_playback` with cover art, title/artist, seekbar,
previous/play/next, shuffle, repeat and an optional lyrics panel. The
now-playing list opens as a separate slide-up activity.

### UltraGear branch

The controller model selects UltraGear presentation: the home shows
`layout_ug_home`, additional items use `ultra_gear_home_additional_*` rows, and
the settings/EQ destinations use the `ultra_gear_*` pages. The same activity
and theme are reused; only fragments, items and dialog variants change.

### Permissions

`PermissionRequestActivity` reads `key_permission_type` and selects one of four
permission fragments (`q9.u`, `f`, `c`, `n` in the decompiled tree). The
UltraGear variant uses `fragment_permission_request_ultra_gear`.

### Settings and firmware

- App/device settings are `fragment_common_list` screens with
  `item_setting_*` rows; toggles, seekbars and version rows are separate item
  layouts.
- Firmware version/update dialogs are `dialog_firmware_version_info`,
  `dialog_update_list`, `dialog_update_ready_content`, with UltraGear
  variants. The wire-level firmware transfer is client work and remains
  hardware-gated.

## 7. Presentation system

### Themes

| Theme | Parent | Status bar | Used by |
|---|---|---|---|
| `Theme.XBoom.White` | `Theme.AppCompat.Light.NoActionBar` | white, light icons | default app theme |
| `Theme.XBoom.Home` | White | `@color/home_bg` (#f0f0f0) | `MainActivity` |
| `Theme.XBoom.FirstHome` | White | black, light icons | `FirstHomeActivity` after splash |
| `Theme.XBoom.Splash` | `Theme.SplashScreen` | black | launcher splash; post theme FirstHome |
| `Theme.XBoom.ConnectGuide` | White | `@color/connect_guide_bg` (#f1f1f1) | `ConnectionGuideActivity` |
| `Theme.XBoom.Black` | White | black, light icons | `NormalBlackActivity`, `DjModeMixOnActivity` |
| `Theme.XBoom.DjMode` | White | `@color/dj_mode_bg` (#0a0a09), light icons | `DjModeActivity` |

The base white theme sets the accent and control tint to
`@color/xboom_highlight` and uses AppCompat light widgets with no action bar.

### Color

| Name | Value | Use |
|---|---|---|
| `xboom_highlight` | `#008191` | accent, activated controls |
| `home_bg` | `#f0f0f0` | home background, home status bar |
| `connect_guide_bg` | `#f1f1f1` | connection guide status bar |
| `dj_mode_bg` | `#0a0a09` | DJ mode status bar |
| `dot_edit_title` | `#505050` | secondary text in dot/home cards |
| `ultragear_bottom_toast_bg` | `#44417f` | UltraGear bottom toast |
| `black`, `white` | `#000000`, `#ffffff` | splash, titles, cards |

`res/values/colors.xml` has 262 entries, including the `bottom_btn_*`,
`command_btn_*`, `dj_*`, `dot_*`, `lighting_*` and `ultra_gear_*` families.

### Typography and styles

- 864 style entries, mostly AppCompat/Material; the app-specific families are
  `HomeStyle`, `HomeAdditionalItemStyle`, `TitleStyle`, `ConnectGuideStyle`,
  `DialogTitleStyle`, `DialogContentStyle`, `UltraGearDialogContentStyle`,
  `UltraGearDialogTitleStyle`, `UserGuide*`, `NormalTextButtonStyle`.
- `TitleStyle.Layout`: 56 dp title bar, white background, 8 dp/14 dp padding.
- `HomeStyle.ConnectButton`: 17 sp, `xboom_primary_text`, borderless button,
  `font_regular`.
- Text styles use `android:fontFamily="@string/font_regular"`, which resolves
  to the system `sans-serif`. Two font files are shipped in `assets/`;
  `font.otf` is loaded by `DotAnimationView` for the dot-matrix glyphs. There
  is no `res/font/` directory.
- 669 dimens cover action bar height, list padding, title bar, seekbars and
  feature-specific spacing.

### Layout patterns

- **Title + container shell** — `activity_normal`, `activity_normal_black`.
- **Common list** — `fragment_common_list` is a single `RecyclerView`
  (`@id/recycler_view_common`); the row type comes from `item_setting_*` and
  `item_normal_*` layouts.
- **Home scroll** — `HomeScrollView` + `FrameLayout` container + optional
  bottom toast.
- **Card** — `androidx.cardview.widget.CardView` with
  `HomeAdditionalItemStyle.CardViewLayout`.
- **Bottom sheet** — `dialog_bottom_sheet_lighting`, `_dot_picker`,
  `_dot_preset`, `_sleep_timer_individual`.
- **View pager** — connection guide, radio tabs, dot animation pager,
  mood pager.
- **Seekbars** — horizontal and vertical variants (`CustomSeekBar`,
  `VerticalSeekBar`, `DjEffectSeekBar`).

### Custom views

Observed as XML tags (counts across app layouts):

| View | Uses |
|---|---|
| `widget.verticalseekbar.VerticalSeekBarWrapper` / `VerticalSeekBar` | 16 / 12 |
| `widget.CustomSeekBar` | 12 |
| `widget.RotaryKnobView` | 6 |
| `widget.CustomCenterStartSeekBar` | 5 |
| `widget.ScrollViewFastScroller` | 5 |
| `home.additionalitem.dotanimation.drawedit.DotAnimationDrawView` | 3 |
| `home.additionalitem.dotanimation.DotAnimationView` | 2 |
| `device.lightingeffect.theme.tabhost.RhythmView` | 2 |
| `device.djmode.DjEffectSeekBar` / `DjEffectVerticalSeekBar` | 4 / 4 |
| `ultragear.equalizer.view.SpinnerCustom` / `CustomCenterStartSeekBar` | 3 / 6 |
| `pl.droidsonroids.gif.GifImageButton` / `GifImageView` | 16 / 2 |
| `com.astuetz.PagerSlidingTabStrip` | 2 |
| `com.github.mikephil.charting.charts.CombinedChart` | 6 |

`HomeScrollView`, `DotAnimationView`, `RhythmView`, the vertical seekbars and
the rotary knob are the app-specific interaction surfaces; the GIF views drive
the animated speaker/effect imagery.

### Motion

- Activity transitions: `slide_in_right`/`slide_out_left` on entry,
  `slide_in_left`/`slide_out_right` on exit; vertical slide up/down for the
  now-playing list.
- Fragment transitions: `fragment_open_enter`, `_open_exit`, `_close_enter`,
  `_close_exit`, `_fade_enter`, `_fade_exit` (AndroidX), plus
  `fragment_fast_out_extra_slow_in`.
- Splash: `splash_slide_left`.
- Color picker popup: `top_defaults_view_color_picker_popup_show` / `_hide`.
- Bottom sheets and snackbars use the Material/Design animations.

### Coach marks

25 overlay layouts: lighting center/bottom, booming light, DJ pro pad,
scratch, tempo, crossfader, echo, FX sound, vocal effects, voice canceller,
DJ sharing, multi-jukebox add/exit/finish/new playlist, music add, recording,
mic volume, auto-sync, cue two, skip variants. They are inflated over the
screen and dismissed by the skip bar (`coach_mark_skip`,
`coach_mark_skip_center`, `coach_mark_skip_djmix`, `coach_mark_skip_long`).

### Landscape

32 layouts have a `layout-land` variant. The main ones are the lighting
effects, playback, karaoke, DJ mode/mix, dual-play, radio, recording and the
UltraGear equalizer. `DjModeMixOnActivity` is forced to landscape in the
manifest; the rest follow the device orientation.

### Data binding

App layouts carry data-binding tags such as
`android:tag="layout/fragment_home_0"`. Binding classes are in the obfuscated
`i6` package (`i6.a` is `activity_home`, `i6.d2` is
`fragment_lighting_effect`, `i6.t1` is `fragment_home`). The generated
`DataBinderMapperImpl` maps `layout/<name>_0` to binding classes; it is the
most reliable layout-to-binding index when class names are obfuscated.

## 8. Layout anatomy

### `activity_home.xml`

```
LinearLayout @id/home_container  (@color/home_bg)
├─ LinearLayout @id/layout_no_connected_title   (logo + tagline, gone)
├─ RelativeLayout @id/layout_connected_title    (logo, power, scroll-up)
└─ RelativeLayout
   ├─ HomeScrollView @id/scroll_view_main
   │  └─ FrameLayout @id/container               (HomeFragment)
   └─ LinearLayout @id/layout_bottom_toast       (EQ description, gone)
```

### `activity_normal.xml`

```
LinearLayout (white)
├─ LinearLayout @id/layout_title  (TitleStyle.Layout, 56 dp)
│  ├─ imageButton_back
│  ├─ imageView_function_icon
│  ├─ textView_title
│  ├─ progress_loading
│  └─ action buttons (user_eq, info, exit, add, edit, more, scan,
│     palette, slider, init, edit_mode_add/delete, done)
└─ FrameLayout @id/container        (feature fragment)
```

### `fragment_home.xml`

Notification card, new-function card, speaker header/power, speaker images,
battery block, function area, headphone/microphone indicators, wireless party
link, UltraGear block. The root is a `LinearLayout` with
`@id/layout_home` and `@color/home_bg`.

### `fragment_playback.xml`

Cover art (`playback_cover_art`, mask, lyrics cover), track info
(`playback_control_track_info`), seekbar (`playback_playtime_seekbar`),
transport (`playback_prev_button`, `playback_play_button`,
`playback_next_button`), shuffle/repeat, lyrics panel
(`playback_lyrics_layout`, `playback_lyrics_scroll`,
`playback_lyrics`), and an empty-state button.

### `fragment_lighting_effect.xml`

`container_lighting_effect` with a `RecyclerView`
(`recycler_view_lighting_effect`) and a flashlight-sync block
(`layout_flashlight_sync`, `toggle_flashlight_sync`,
`txt_flashlight_sync_title`). Effect pages are separate layouts.

### `fragment_first_home.xml`

`layout_splash`, `layout_main`, `scroll_view_main`, `imageView_icon`,
`textView_title`, `textView_content`, `layout_bluetooth_request`,
`button_connect`, `button_connect_later`, `layout_bottom`, `btn_setting`,
`btn_cancel`.

### `fragment_common_list.xml`

A single `RecyclerView` (`recycler_view_common`). The screen content is
entirely adapter-driven; this is why settings, speaker settings and function
selection share one layout.

## 9. Resource map and regeneration

```
work/apktool/
├─ AndroidManifest.xml          decoded manifest
├─ apktool.yml                  decode metadata
├─ res/layout/                  437 layouts
├─ res/layout-land/             32 landscape layouts
├─ res/values/                  strings, styles, colors, dimens, arrays,
│                               bools, integers, ids, plurals, public, attrs
├─ res/drawable*/               484 drawables
├─ res/color/                   111 color state lists
├─ res/anim/                    43 animations
├─ res/animator/                26 animators
├─ assets/                      Cinema.json, Custom.json, DTS_Headphone_X.json,
│                               HealingTherapy.json, SOUND_BOOST.json,
│                               sound_check.wav, connection_success.wav,
│                               tag.wav, font.otf, font.ttf, dexopt/
├─ classes.dex, classes2.dex    copied, not decoded
├─ original/                    original manifest/signature material
└─ unknown/                     unknown files
```

App layout families: `fragment_*` 95, `dialog_*` 38, `coach_mark_*` 25,
`item_*` 112, `ultra_gear_*` 10, `activity_*` 6, plus the tab/header/splash/
custom/dot/diaolg singles.

Library layout families in the same tree: `abc_*`, `mtrl_*`, `design_*`,
`material_*`, `notification_*`, `mr_*`, `select_*`, `support_*`, `top_*`,
`recycler*`, `psts*`, `test_*` and Play/Firebase resources. Do not treat those
as app screens.

To regenerate (requires an explicitly reopened analysis; see `AGENTS.md`):

```sh
cd LG_DECOMP/prototype
apktool d --no-src -f -o work/apktool work/com.lge.media.lgxboom.apk
```

`--no-src` keeps code decompilation closed. Removing it would produce smali and
is out of scope.

## 10. Limits

- Static only: no runtime UI, no interaction, no screenshots, no accessibility
  tree. Flows are inferred from intents, fragment transactions and enum
  routing.
- The `bb.s` (UltraGear settings) `onCreateView` is not decompiled; its layout
  is not in the map. `FOLDER_TRACKS` and a few shared pages are likewise
  unresolved.
- Some fragments reuse layouts across destinations (lighting palette, media
  list, common list). The table reports the primary layout, not every
  conditional branch.
- `ONE_TOUCH_MODE_LIGHTING` has a tag string that says "Playlist" in the
  decompiled switch while the class and layout are lighting; the table keeps
  the class/layout mapping.
- Split resources (`config.mdpi`, `config.en`) were not merged; some drawable
  references are unresolved, and the mdpi assets are not in this tree.
- Dynamic content (CDN notifications, feature flags, device capability checks)
  changes what the home and feature screens show at runtime.
- Account/cloud UI (`activity_lg_login`, `lgalamp.com`) is excluded with the
  telemetry boundary and was not mapped.

## Appendix A — destination map

`b9.h` destination, runtime fragment tag, primary layout. Layout `—` means not
recovered from the frozen sources.

| Destination | Fragment tag | Layout |
|---|---|---|
| `HOME_NOTIFICATION` | HomeNotificationFragment | `fragment_home_notification` |
| `PLAYER` | PlaybackFragment | `fragment_playback` |
| `APP_SETTING` | AppSettingFragment | `fragment_common_list` |
| `DEVICE_SETTING` | DeviceSettingFragment | `fragment_common_list` |
| `DEVICE_SETTING_DIRECT_UPDATE` | DeviceSettingFragment | `fragment_common_list` |
| `DEVICE_SETTING_DIRECT_VERSION_INFO` | DeviceSettingFragment | `fragment_common_list` |
| `RECORDING` | Mp3RecordingFragment | `fragment_recording` |
| `SAMPLER_CREATOR` | Mp3RecordingFragment | `fragment_recording` |
| `SOUND_EFFECT` | DeviceSoundEffectFragment | `fragment_sound_effect` |
| `LIGHTING_EFFECT` | DeviceLightingEffectFragment | `fragment_lighting_effect` |
| `MULTI_JUKE_BOX` | MultiJukeBoxFragment | `fragment_multijukebox` |
| `SOUND_CAPSULE` | SoundCapsuleFragment | `fragment_sound_capsule` |
| `CD_LIST` | DeviceAudioListFragment | `fragment_media_list` |
| `FOLDER_LIST` | DeviceFolderListFragment | `fragment_media_list` |
| `FILE_LIST` | DeviceFileListFragment | `fragment_media_list` |
| `RADIO` | DeviceRadioFragment / DeviceNewRadioFragment | `fragment_radio_viewpager` / `fragment_new_radio_tabs` |
| `DAB` | DeviceDabRadioFragment | `fragment_dab_radio` |
| `WIRELESS_PARTY_LINK` | GroupPlayFragment | `fragment_group_play` |
| `DUAL_MODE` | StereoPlayCreateFragment | `fragment_stereo_play_create` |
| `DUAL_MODE_MODIFY` | StereoPlayModifyFragment | `fragment_stereo_play_modify` |
| `MULTI_MODE` | MultiPlayFragment | `fragment_multi_play` |
| `DUAL_PLAY` | DualPlayConnectModeFragment | `fragment_dual_play_setting` |
| `DUAL_PLAY_INFO` | DualPlayHelpFragment | `fragment_dual_play_guide` |
| `DUAL_PLAY_OLD` | DualPlayOldConnectModeFragment | `fragment_dual_play_old_setting` |
| `DUAL_PLAY_OLD_INFO` | DualPlayOldHelpFragment | `fragment_dual_play_old_guide` |
| `USB2_FOLDER_LIST` | DeviceUsb2FolderListFragment | `fragment_media_list` |
| `USB2_FILE_LIST` | DeviceUsb2FileListFragment | `fragment_media_list` |
| `MY_PLAYLIST` | UserPlaylistsFragment | `fragment_user_playlist` |
| `USER_PLAYLIST_MEMBER` | UserPlaylistMembersFragment | `fragment_user_playlist` |
| `FOLDER_TRACKS` | FolderTracksFragment | `—` |
| `MUSIC_LIBRARY_ADD` | SongAddFragment (default tag) | `fragment_media_list` |
| `MUSIC_LIBRARY_ADD_NEW_PLAYLIST` | SongAddFragment (default tag) | `fragment_media_list` |
| `ALARM` | AlarmSettingFragment | `fragment_alarm_setting` |
| `AUTO_MUSIC_PLAY` | AutoMusicPlayFragment | `fragment_automusicplay` |
| `AUTO_MUSIC_PLAY_DISTANCE` | AutoMusicPlayDistanceFragment | `fragment_automusicplay_distance` |
| `MULTI_PAIRING_MODE` | MultiPairingFragment | `fragment_multipairing` |
| `AUDIO_GUIDANCE` | AudioGuidanceFragment | `fragment_common_list` |
| `OPEN_SOURCE_LICENSE` | OpenSourceFragment | `fragment_open_source` |
| `AUTO_MUSIC_PLAY_HELP` | AutoMusicPlayHelpFragment | `fragment_automusicplay_help` |
| `AUTO_MUSIC_PLAY_DISTANCE_HELP` | AutoMusicPlayDistanceHelpFragment | `fragment_automusicplay_distance_help` |
| `KARAOKE` | DeviceKaraokeFragment | `fragment_karaoke` |
| `MY_MUSIC_FILE` | FoldersFragment | `fragment_sticky_header_list_folder` |
| `ALL_FILES` | SongsFragment | `fragment_media_list` |
| `NOW_PLAYING_LIST` | NowPlayingListFragment | `fragment_now_playing_list` |
| `MANUAL_DOWNLOAD_REGION_SELECT` | ManualDownloadRegionSelectFragment | `fragment_manual_download_region_select` |
| `MOOD_EDIT` | MoodMyPickEditFragment | `fragment_mood_edit` |
| `DOT_ANIMATION_MAIN_EDIT` | DotAnimationMainEditFragment | `fragment_dot_animation_list_edit` |
| `DOT_ANIMATION_STRING_INPUT` | DotAnimationStringInputFragment | `fragment_dot_animation_string_input` |
| `DOT_ANIMATION_EDIT` | DotAnimationEditFragment | `fragment_dot_animation_edit` |
| `DOT_ANIMATION_DRAW_EDIT` | DotAnimationDrawEditFragment | `fragment_dot_animation_draw_edit` |
| `WOOFER_LIGHTING_EDIT` | WooferLightingEditFragment | `fragment_woofer_lighting_edit` |
| `SLEEP_TIMER` | SleepTimerFragment | `fragment_sleep_timer` |
| `TERMS_OF_USE` | TermsOfUseFragment | `fragment_terms_of_use` |
| `FUNCTION_SELECT` | FunctionSelectFragment | `fragment_common_list` |
| `LIGHTING_STORY` | LightingStoryFragment | `fragment_lighting_story` |
| `LIGHTING` | LightFragment | `fragment_ultra_gear_pallette` |
| `ULTRA_GEAR_APP_SETTING` | UltraGearSettingFragment | `—` |
| `ULTRA_GEAR_APP_SETTING_DIRECT_UPDATE` | UltraGearSettingFragment | `—` |
| `ULTRA_GEAR_APP_SETTING_DIRECT_VERSION_INFO` | UltraGearSettingFragment | `—` |
| `ULTRA_GEAR_OPEN_SOURCE_LICENSE` | UltraGearOpenSourceFragment | `fragment_ultra_gear_open_source` |
| `ULTRA_GEAR_EQUALIZER` | UltraGearEqualizerFragment | `fragment_ultra_gear_equalizer_wing` |
| `ULTRA_GEAR_EQUALIZER_EDIT` | UltraGearEqualizerEditFragment | `fragment_ultra_gear_equalizer_edit_wing` |
| `ULTRA_GEAR_PALETTE` | LightFragment | `fragment_ultra_gear_pallette` |
| `ULTRA_GEAR_SETTING_HELP` | UltraGearSettingHelpFragment | `fragment_ultra_gear_setting_help` |
| `ULTRA_GEAR_SETTING_DOWNLOAD_REGION` | UltraGearSettingDownLoadManualRegionFragment | `fragment_ultra_gear_setting_download_manual` |
| `ULTRA_GEAR_TERMS_OF_USE` | UltraGearTermsOfUseFragment | `fragment_ultra_gear_terms_of_use` |
| `ULTRA_GEAR_FUNCTION_SELECT` | UltraGearFunctionSelectFragment | `fragment_function_select_ultra_gear` |
| `LED_DISPLAY` | LEDDisplayFragment | `fragment_common_list` |
| `SPEAKER_SETTING` | SpeakerSettingFragment | `fragment_common_list` |
| `LEVEL` | SpeakerSettingLevelFragment | `fragment_common_list` |
| `DISTANCE` | SpeakerSettingDistanceFragment | `fragment_common_list` |
| `LABORATORY` | LaboratoryFragment | `fragment_laboratory` |
| `HEALING_THERAPY` | HealingTherapySettingFragment | `fragment_healing_therapy_setting` |
| `ONE_TOUCH_MODE` | OneTouchModeInitFragment | `fragment_one_touch_mode_permission` |
| `ONE_TOUCH_MODE_STORAGE` | OneTouchModeStorageFragment | `fragment_one_touch_mode_permission` |
| `ONE_TOUCH_MODE_BATTERY` | OneTouchModeBatteryFragment | `fragment_one_touch_mode_permission` |
| `ONE_TOUCH_MODE_PLAYLIST` | OneTouchModePlaylistFragment | `fragment_one_touch_mode_playlist` |
| `ONE_TOUCH_MODE_SONGLIST` | OneTouchModeSonglistFragment | `fragment_one_touch_mode_songlist` |
| `ONE_TOUCH_MODE_LIGHTING` | OneTouchModePlaylistFragment | `fragment_one_touch_mode_lighting` |
| `ONE_TOUCH_MODE_LIGHTING_ALL` | OneTouchModeLightingAllFragment | `fragment_one_touch_mode_lighting_all` |
| `ONE_TOUCH_MODE_LIGHTING_EACH` | OneTouchModeLightingEachFragment | `fragment_one_touch_mode_lighting_each` |
| `ONE_TOUCH_MODE_ETC` | OneTouchModeEtcFragment | `fragment_one_touch_mode_etc` |
| `ONE_TOUCH_MODE_ETC_SLEEP_TIMER` | OneTouchModeEtcSleepTimerIndividualFragment | `fragment_sleep_timer` |
| `ONE_TOUCH_MODE_SETTING` | OneTouchModeSettingFragment | `fragment_one_touch_mode_setting` |
| `SLEEP_TIMER_INDIVIDUAL` | SleepTimerIndividualFragment | `fragment_sleep_timer_individual` |
| `BLUETOOTH_AUTO_POWER_ON` | BluetoothAutoPowerOnFragment | `fragment_common_list` |
| `THINQ_NOTIFICATION` | HomeThinQNotificationFragment | `fragment_home_thinq_notification` |
