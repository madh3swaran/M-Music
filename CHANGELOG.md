<div align="center">

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0F172A,50:1E3A8A,100:38BDF8&height=140&section=header&text=M%20MUSIC%20CHANGELOG&fontSize=44&fontColor=F8FAFC&desc=RELEASE%20TELEMETRY%20%E2%80%A2%20BUILD%203%20(LATEST)&descSize=15" width="100%" />

[![Build](https://img.shields.io/badge/CURRENT%20BUILD-BUILD%203%20(vCode%203)-38BDF8?style=for-the-badge&logo=github&logoColor=0F172A)](https://github.com/madh3swaran/M-Music/releases)
[![Target](https://img.shields.io/badge/ANDROID-7.0%20--%2017-3DDC84?style=for-the-badge&logo=android&logoColor=0F172A)](#)

</div>

<p align="center">
  <img src="./screenshots/01-home-library.jpg" alt="M Music Home UI" width="220"/>
  &nbsp;&nbsp;
  <img src="./screenshots/02-now-playing.jpg" alt="M Music Now Playing" width="220"/>
</p>

---

## 🚀 Build 3 — *Fluidity, Customization & App-Wide OTA* `(Latest)`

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

- Rebranded package and app from `PixelMusic` (`com.mady.pixelmusic`) to **M Music** (`com.mady.mmusic`).
- Added persistent disk cache (`SongCacheHelper`) + fast background `MusicScanner` (skipping `Android/` and hidden folders).
- Added Dynamic Album Art Colour (`DynamicColorHelper`) and live audio format + `Hz` badge via `MediaExtractor`.
- Added Configure Tabs in Settings, 3-dot player menu, flat song list, Material UI 2 round-filled icon, and Android 7.0 – 17 (`minSdk 24`, `targetSdk 35`) support.
