<div align="center">

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0F172A,50:1E3A8A,100:38BDF8&height=140&section=header&text=M%20MUSIC%20CHANGELOG&fontSize=44&fontColor=F8FAFC&desc=RELEASE%20TELEMETRY%20%E2%80%A2%20BUILD%205%20(LATEST)&descSize=15" width="100%" />

[![Build](https://img.shields.io/badge/CURRENT%20BUILD-BUILD%205%20(vCode%205)-38BDF8?style=for-the-badge&logo=github&logoColor=0F172A)](https://github.com/madh3swaran/M-Music/releases)
[![Target](https://img.shields.io/badge/ANDROID-7.0%20--%2017-3DDC84?style=for-the-badge&logo=android&logoColor=0F172A)](#)

</div>

<p align="center">
  <img src="./screenshots/01-home-library.jpg" alt="M Music Home UI" width="220"/>
  &nbsp;&nbsp;
  <img src="./screenshots/02-now-playing.jpg" alt="M Music Now Playing" width="220"/>
</p>

---

## 🚀 Build 5 — *One UI Settings, Light Mode Player Sync & Separate Floating Controls* `(Latest)`

### ✨ New & Upgraded Systems
- **Samsung One UI Expandable Settings**:
  - Redesigned `SettingsActivity` with a large One UI title header, clean grouped rounded cards, and collapsible/expandable sections (`Appearance & Display`, `Audio, DSP & Playback`).
  - Removed `v1.0.0` text and replaced it with `Build 5`.
- **Face-Centered Ben 10 Dev Profile Picture**:
  - Cropped and centered the uploaded Ben 10 Omniverse image (`512×512`) as a round-filled `ShapeableImageView` avatar (`ic_dev_avatar`).
- **Unique Round-Filled `M` + Music App Icon**:
  - Updated `ic_launcher_foreground` with a bold, round-filled **M** fused with a musical note on a vibrant violet-to-cyan gradient disc.
- **Light Mode Player Fix**:
  - Fixed `DynamicColorHelper` so Light Mode keeps its bright surface background on `NowPlayingActivity` instead of being overridden by dark album palette colors.
- **Separate Floating Tabs & Surrounding Active Indicator**:
  - Added a crisp surrounding pill indicator (`bg_tab_pill_indicator`) around the active bottom tab and refined `miniPlayerCard` proportions (`60dp` height, `24dp` radius).
- **Separate Floating Equalizer, Speed & Timer Pods**:
  - Separated Equalizer, Speed, and Sleep Timer in `NowPlayingActivity` into 3 independently floating pill cards.
- **Hi-Res Hz & All Open-Source Formats**:
  - Expanded format telemetry & documentation to cover `44.1–384 kHz / 32-bit`, `DSD64–256`, and all Media3 + FFmpeg open-source codecs (`FLAC`, `ALAC`, `WAV`, `APE`, `WV`, `DSF`, `DFF`, `OPUS`, `OGG`, `AAC`, `M4A`, `MP3`, `WMA`, `AMR`, `MIDI`, `MKA`, `AIFF`, `TAK`, `TTA`).

---

## 🚀 Build 4 — *Cyber-HUD Overhaul, Inline Folders & File Manager Playback*

### ✨ New & Upgraded Systems
- **File Manager "Open With" Playback (`ACTION_VIEW`)**:
  - Registered `android.intent.action.VIEW` intent filters in `AndroidManifest.xml` for `content://` and `file://` audio URIs (`audio/*`, `application/ogg`, `application/x-ogg`, `application/itunes`) so **M Music** appears in Android file manager player lists.
  - Added `handleIncomingIntent` and `onNewIntent` in `MainActivity` to immediately queue and open `NowPlayingActivity` for external audio files.
- **Hi-Tech & Futuristic App UI + Modernized Bottom Bar**:
  - Upgraded the Dark palette (`colors.xml` / `styles.xml`) to deep space-obsidian (`#05070D`), cyber-glass surfaces (`#0C111D` / `#131B2E`), hyper-cyan (`#00F0FF`), and cyber-violet (`#A855F7`).
  - Redesigned the floating bottom tab dock (`cardFloatingTabs` with neon gradient `bg_tab_pill_indicator`), mini-player (`miniPlayerCard`), HUD header, and song/group cards (`item_song.xml`, `item_group.xml`).
  - Upgraded `NowPlayingActivity` into a futuristic audiophile console (`AUDIO ENGINE • ACTIVE` HUD pill, glowing `266dp` framed art, pill-framed transport pods, and bordered utility capsule).
- **Special Like Shockwave & Spring Effect (`AnimUtils.playLikeEffect`)**:
  - Tapping Like in `NowPlayingActivity` or the song list triggers haptic feedback, a multi-stage spring + tilt pop, and an expanding neon shockwave ring burst.
- **Recoded Cyber-Sakura Anime Theme & 17 Unique Mecha Icons**:
  - Recoded `Theme.MMusic.Cartoon` with a Cyber-Sakura / Neon Mecha palette (`#090612` indigo bg, `#FF2E93` neon sakura, `#00F5D4` electric cyan).
  - Replaced all 17 `ic_cartoon_*.xml` UI drawables with sharp, custom Cyber-Mecha vector icons.

---

## 🚀 Build 3 — *Fluidity, Customization & App-Wide OTA*

### ✨ New & Upgraded Systems
- **App-Wide GitHub Update Integration (`UpdateChecker`)**:
  - Integrated session-aware update checks across `MainActivity`, `NowPlayingActivity`, and `SettingsActivity` so the app checks `api.github.com/repos/madh3swaran/M-Music/releases/latest` once per session without duplicate API calls.
  - Added direct `.apk` asset resolution (`browser_download_url`) with a **Download APK** action (falling back to **GitHub** release page) alongside **Telegram** (`https://t.me/+P4u9eSIGmFoxZTk1`).
  - Synced up-to-date status toast dynamically with `BuildConfig.VERSION_NAME` and added `isDestroyed()` safety guards.
- **Theme-Matched Player Controls**:
  - Tinted Now Playing transport, header, and utility controls (`btnBack`, `btnMorePlayer`, `btnNowFavorite`, `btnPrev`, `btnNext`, `btnShuffle`, `btnRepeat`, `btnEqualizer`, `btnSleepTimer`, `btnSpeed`) using `?pmPrimary` and `?pmSecondary`.
- **Dewdrop SeekBar Physics**:
  - Added custom `seekbar_dewdrop_thumb` and `seekbar_dewdrop_progress` drawables (`splitTrack="false"`) paired with smooth `scaleY` spring animation (`1.35f` on drag start, `1.0f` on release) in `NowPlayingActivity`.
- **7 Album Art Geometries**:
  - Expanded `SettingsActivity` and `NowPlayingActivity` to support:
    `Square` • `Rounded Corners Square` • `Round` • `Old Radio Round` • `Vinyl Record Disc` • `Squircle` • `Framed Card`.
- **Merged Themes & Background**:
  - Consolidated **Themes** and **Background** into a single **Themes & Background** entry in Settings with a clean 2-option launcher (`Themes & Theme Studio` / `Background & Wallpaper`).
- **Auto-Show Intro / What's New on Every Update**:
  - Updated `ChangelogBottomSheet.showIfNeeded` to compare `BuildConfig.VERSION_CODE` (`3`) dynamically so the changelog sheet automatically pops up after every app update.
- **Redesigned Developer Info Card & Version Sync**:
  - Upgraded `cardDeveloper` in `activity_settings.xml` with an elevated bordered surface, accent badge icon, and structured role pills.
  - Bound `tvAppVersion` in `SettingsActivity` directly to `BuildConfig.VERSION_NAME` (`Build 3`).

---

## ⚡ Build 2 — *Apple Music Bar, Rust Core & Fluent Themes*

- **Apple Music-Style Floating Tab Bar**: `cardFloatingTabs` (`28dp` corner radius, `56dp` height) with active pill indicator (`bg_tab_pill_indicator`) and automatic spacing.
- **Fluent In-App Theme Switching**: Disabled launcher alias toggling on theme changes so switching themes stays smoothly inside Settings without exiting.
- **Electric Cyan & Gold Cartoon/Anime Theme**: `#0F172A` / `#38BDF8` / `#FBBF24` palette with full-color un-tinted cartoon icons.
- **Rust Native Core (`libmmusic_core.so`)**: Added ARM64 Rust `cdylib` (`mmusic_rust/`) via `RustCore` JNI bridge.
- **Touch & Interaction Animations**: Attached `AnimUtils.attachTouchBounce` to song rows and interactive controls.
- **Settings Refinement**: Removed AI Smart Mix & synced lyrics, moved Supported Audio Formats into Version Info, and added Crossfade, Dynamic Album Art Colour, and Instant Cache & Background Sync switches.

---

## 🎵 Build 1 — *Foundation*

- Initial **M Music** (`com.mady.mmusic`) architecture.
- Added persistent disk cache (`SongCacheHelper`) + fast background `MusicScanner` (skipping `Android/` and hidden folders).
- Added Dynamic Album Art Colour (`DynamicColorHelper`) and live audio format + `Hz` badge via `MediaExtractor`.
- Added Configure Tabs in Settings, 3-dot player menu, flat song list, Material UI 2 round-filled icon, and Android 7.0 – 17 (`minSdk 24`, `targetSdk 35`) support.
