<div align="center">

<!-- HI-TECH ANIMATED HEADER -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F172A,50:1E3A8A,100:38BDF8&height=220&section=header&text=M%20MUSIC&fontSize=74&fontColor=F8FAFC&animation=fadeIn&fontAlignY=36&desc=NEXT-GEN%20OFFLINE%20AUDIOPHILE%20ENGINE%20%E2%80%A2%20MEDIA3%20%2B%20FFMPEG%20%2B%20RUST&descAlignY=62&descSize=16" width="100%" />

[![Typing SVG](https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=20&duration=2800&pause=900&color=38BDF8&center=true&vCenter=true&width=720&lines=Pure+Offline+Bit-Perfect+Playback;Media3+ExoPlayer+%2B+Jellyfin+FFmpeg+%2B+ARM64+Rust+Core;Dewdrop+SeekBar+%E2%80%A2+Dynamic+Palette+%E2%80%A2+7+Album+Art+Geometries;App-Wide+GitHub+OTA+Updater+%E2%80%A2+Android+7.0+%E2%80%93+17+(API+24%2B))](https://github.com/madh3swaran/M-Music)

<br/>

[![Platform](https://img.shields.io/badge/ANDROID-7.0%20--%2017%20(API%2024%2B)-0F172A?style=for-the-badge&logo=android&logoColor=3DDC84)](https://developer.android.com)
[![Version](https://img.shields.io/badge/VERSION-3%20(LATEST)-0F172A?style=for-the-badge&logo=githubactions&logoColor=38BDF8)](./CHANGELOG.md)
[![Package](https://img.shields.io/badge/PACKAGE-com.mady.mmusic-0F172A?style=for-the-badge&logo=googleplay&logoColor=A855F7)](#)
[![Core](https://img.shields.io/badge/CORE-MEDIA3%20%2B%20FFMPEG%20%2B%20RUST-0F172A?style=for-the-badge&logo=rust&logoColor=FBBF24)](#system-architecture)
[![License](https://img.shields.io/badge/LICENSE-GPL--3.0-0F172A?style=for-the-badge&logo=gnu&logoColor=EF4444)](#license)

<br/>

<a href="https://github.com/madh3swaran/M-Music/releases">
  <img src="https://img.shields.io/badge/DOWNLOAD%20LATEST%20APK-GITHUB%20RELEASES-38BDF8?style=for-the-badge&logo=github&logoColor=0F172A" alt="Download on GitHub"/>
</a>
&nbsp;&nbsp;
<a href="https://t.me/+P4u9eSIGmFoxZTk1">
  <img src="https://img.shields.io/badge/JOIN%20COMMUNITY-TELEGRAM%20CHANNEL-26A5E4?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram Channel"/>
</a>

<br/><br/>

> **M Music** is a high-precision, zero-bloat offline music player engineered for Android 7.0 through Android 17. Combining **AndroidX Media3**, **Jellyfin FFmpeg Decoder**, an **ARM64 Rust native core (`libmmusic_core.so`)**, and **Material 3 Dynamic UI**, it delivers instant library startup, bit-perfect multi-format playback, and fluid tactile motion.

</div>

---

## 📑 Table of Contents

- [⚡ Interface Showcase](#-interface-showcase)
- [🧠 Core Engineering & Features](#-core-engineering--features)
- [🎧 Supported Audio Formats](#-supported-audio-formats)
- [🏗️ System Architecture](#️-system-architecture)
- [🎨 Theme & Customization Matrix](#-theme--customization-matrix)
- [🚀 App-Wide OTA Update System](#-app-wide-ota-update-system)
- [📦 Repository Structure](#-repository-structure)
- [📲 Installation](#-installation)
- [🔗 Official Channels](#-official-channels)
- [📄 License](#-license)

---

## ⚡ Interface Showcase

<p align="center">
  <img src="./screenshots/01-home-library.jpg" alt="M Music Home & Floating Tab Bar" width="185"/>
  &nbsp;&nbsp;
  <img src="./screenshots/02-now-playing.jpg" alt="M Music Now Playing & Dewdrop SeekBar" width="185"/>
  &nbsp;&nbsp;
  <img src="./screenshots/03-player-menu.jpg" alt="M Music 3-Dot Player Menu" width="185"/>
</p>

<p align="center">
  <img src="./screenshots/04-settings-appearance.jpg" alt="Settings - Appearance & Audio" width="220"/>
  &nbsp;&nbsp;&nbsp;
  <img src="./screenshots/05-settings-creator.jpg" alt="Settings - Creator & GitHub Update" width="220"/>
</p>

---

## 🧠 Core Engineering & Features

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>🎧 Audiophile Playback Engine</h3>
      <ul>
        <li><b>Media3 ExoPlayer + FFmpeg Decoder</b>: Hardware and software decoding pipeline supporting lossless, high-resolution, and legacy formats.</li>
        <li><b>Live Stream Telemetry</b>: Real-time codec &amp; sample rate pill (e.g., <code>MP3 • 44100 Hz</code>, <code>FLAC • 96000 Hz</code>) displayed directly under the playing track.</li>
        <li><b>Precision DSP Suite</b>: Gapless Playback, Crossfade Playback, Multi-Band Equalizer &amp; Bass Boost, Skip Silence, Sleep Timer, and Variable Playback Speed.</li>
        <li><b>Smart Hardware Integration</b>: Automatic Pause on Headset Unplug and Android 13–17 media notification controls.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>💧 Fluid &amp; Adaptive Player UI</h3>
      <ul>
        <li><b>Dewdrop SeekBar Physics</b>: Custom <code>seekbar_dewdrop_thumb</code> &amp; <code>seekbar_dewdrop_progress</code> drawables with smooth <code>scaleY</code> spring expansion while dragging.</li>
        <li><b>Theme-Matched Controls</b>: Transport, header, favorite, and utility buttons automatically tint to <code>?pmPrimary</code> and <code>?pmSecondary</code>.</li>
        <li><b>Medium Centered Album Art</b>: Balanced <code>256dp × 256dp</code> centerpiece with optional Vinyl Spin animation.</li>
        <li><b>3-Dot Quick Action Menu</b>: Instant access to Equalizer, Sleep Timer, Playback Speed, Audio &amp; App Settings, and Track Details.</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>🎨 Themes, Tabs &amp; Art Studio</h3>
      <ul>
        <li><b>Unified Themes &amp; Background</b>: Single streamlined Settings control for Dark, Light, Electric Cyan &amp; Gold Cartoon/Anime, Custom Theme Studio, and Wallpaper overlays.</li>
        <li><b>Dynamic Album Art Palette</b>: Real-time <code>Palette</code> color extraction adapts Now Playing accents to the current track artwork.</li>
        <li><b>7 Album Art Geometries</b>: Switch live between <code>Square</code>, <code>Rounded Corners</code>, <code>Round</code>, <code>Old Radio Round</code>, <code>Vinyl Disc</code>, <code>Squircle</code>, and <code>Framed Card</code>.</li>
        <li><b>Apple Music-Style Floating Bar</b>: Frosted <code>28dp</code> pill navigation bar with active tab indicator and dynamic spacing when tabs are toggled.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>⚡ Speed, Rust Core &amp; OTA</h3>
      <ul>
        <li><b>ARM64 Rust Native Core</b>: Compiled <code>cdylib</code> (<code>libmmusic_core.so</code>) integrated via <code>RustCore</code> JNI bridge.</li>
        <li><b>Instant Cache + Background Sync</b>: Zero-wait launch from persistent <code>songs_cache.json</code> while silently syncing new tracks in the background.</li>
        <li><b>Minimum Duration Filter</b>: Hide short notification clips/ringtones cleanly from Audio &amp; Playback settings.</li>
        <li><b>Auto What's New Sheet</b>: <code>ChangelogBottomSheet</code> pops up automatically on every version upgrade.</li>
      </ul>
    </td>
  </tr>
</table>

---

## 🎧 Supported Audio Formats

| Category | Formats | Decoder Pipeline |
| :--- | :--- | :--- |
| **Lossless / Hi-Res** | `FLAC`, `ALAC`, `WAV`, `APE`, `WV` (WavPack), `DSF` / `DSD` | Media3 + Jellyfin FFmpeg |
| **Modern Lossy** | `OPUS`, `OGG` (Vorbis), `AAC`, `M4A`, `MP3` | Media3 Native + FFmpeg |
| **Containers & Legacy** | `MIDI`, `MID`, `WMA`, `AMR`, `3GP`, `MKA`, `WEBM` | FFmpeg Audio Extractor |
| **Live Telemetry** | Real-time codec detection &amp; `Hz` sample rate extraction | Android `MediaExtractor` |

---

## 🏗️ System Architecture

```text
M Music (com.mady.mmusic • Version 3 • API 24–36+)
├── Presentation & UI Layer (AndroidX + Material 3 + Dynamic Palette)
│   ├── MainActivity           ── Apple-Style Floating Tab Bar, Library Grid, Mini Player
│   ├── NowPlayingActivity     ── 256dp Centered Art, Dewdrop SeekBar, 7 Shapes, 3-Dot Menu
│   ├── SettingsActivity       ── Themes & Background, Audio & Playback, Adaptive Creator Card
│   └── ChangelogBottomSheet   ── Dynamic Version-Tracked What's New Sheet
├── Audio & DSP Pipeline
│   ├── Media3 ExoPlayer       ── Gapless, Crossfade, Speed Control, Equalizer & Sleep Timer
│   └── Jellyfin FFmpeg        ── Universal Lossless & Compressed Codec Support
├── Native Rust Layer
│   └── mmusic_rust/           ── ARM64-v8a cdylib (libmmusic_core.so) via RustCore JNI
└── Storage, Cache & OTA
    ├── SongCacheHelper        ── Instant JSON Library Index + Background MediaScanner
    └── UpdateChecker          ── App-Wide GitHub Releases API + Direct APK Asset Resolver
```

---

## 🎨 Theme & Customization Matrix

| Feature | Options / Behavior |
| :--- | :--- |
| **Built-in Themes** | `M Dark`, `M Light`, `Cartoon / Anime` (Electric Cyan & Gold), `Custom Theme Studio` |
| **Backgrounds** | Theme Surface, Custom Gallery Wallpaper + Adjustable Dim Overlay |
| **Album Art Styles (7)** | `Square`, `Rounded Corners Square`, `Round`, `Old Radio Round`, `Vinyl Record Disc`, `Squircle`, `Framed Card` |
| **Configurable Tabs** | Toggle `Songs`, `Albums`, `Artists`, `Folders`, `Favorites` with automatic pill spacing |
| **Creator & Dev Card** | Fully theme-adaptive (`?pmSurface`, `?pmPrimary`, `?pmSecondary`, `?pmBackground`) |

---

## 🚀 App-Wide OTA Update System

`UpdateChecker` is integrated across **`MainActivity`**, **`NowPlayingActivity`**, and **`SettingsActivity`**:
1. **Session-Smart Auto Check**: Queries `https://api.github.com/repos/madh3swaran/M-Music/releases/latest` once per app session without redundant network requests during navigation or theme switches.
2. **Direct APK Asset Detection**: Parses the GitHub release `assets` array for a `.apk` `browser_download_url` and offers a one-tap **Download APK** button (with **Telegram** channel and **Later** options).
3. **Manual Check**: Tap **Check for Updates** in Settings anytime for a live status check against `BuildConfig.VERSION_NAME` (`Version 3`).

---

## 📦 Repository Structure

| Path | Description |
| :--- | :--- |
| `pixel_music_apk/` | Full Android project (Java/Smali bytecode, Material 3 XML layouts, drawables, manifests) |
| `mmusic_rust/` | ARM64 Rust native library crate (`Cargo.toml`, `src/lib.rs`) |
| `screenshots/` | Latest UI screenshots showcasing Home, Now Playing, 3-Dot Menu & Settings |
| `README.md` | High-tech project documentation |
| `CHANGELOG.md` | Version-by-version release telemetry |

---

## 📲 Installation

1. Download the latest signed **`M_Music.apk`** from [GitHub Releases](https://github.com/madh3swaran/M-Music/releases) or the [Telegram Channel](https://t.me/+P4u9eSIGmFoxZTk1).
2. Enable **Install from Unknown Sources** if prompted by Android.
3. Install and launch **M Music** — your music library loads instantaneously via cache & background sync.

---

## 🔗 Official Channels

- **GitHub Releases**: https://github.com/madh3swaran/M-Music/releases
- **Telegram Channel**: https://t.me/+P4u9eSIGmFoxZTk1
- **Architect / Developer**: Mady (`@madh3swaran`)

---

## 📄 License

Distributed under the **GNU General Public License v3.0 (GPL-3.0-or-later)**.
Third-party components: **AndroidX Media3** (Apache-2.0), **Jellyfin Media3 FFmpeg Decoder** (GPL-3.0), **Material Components for Android** (Apache-2.0), and **Glide** (BSD / Apache-2.0).
