<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:05070D,50:4C1D95,100:00F0FF&height=210&section=header&text=M%20MUSIC&fontSize=72&fontColor=F8FAFC&animation=fadeIn&fontAlignY=36&desc=HI-RES%20OFFLINE%20AUDIOPHILE%20ENGINE%20%E2%80%A2%20MEDIA3%20%2B%20FFMPEG%20%2B%20RUST&descAlignY=62&descSize=15" width="100%" />

[![Typing SVG](https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=19&duration=2600&pause=800&color=00F0FF&center=true&vCenter=true&width=720&lines=Pure+Offline+Bit-Perfect+Playback+%E2%80%A2+44.1%E2%80%93384+kHz;Media3+ExoPlayer+%2B+Jellyfin+FFmpeg+%2B+ARM64+Rust+Core;M+Light+%E2%80%A2+M+Dark+%E2%80%A2+Shadow-Monarch+Anime+Theme;In-App+OTA+Downloader+%E2%80%A2+Android+7.0+%E2%80%93+17+(API+24%2B))](https://github.com/madh3swaran/M-Music)

<br/>

[![Stars](https://img.shields.io/github/stars/madh3swaran/M-Music?style=for-the-badge&color=00F0FF&labelColor=05070D&logo=github)](https://github.com/madh3swaran/M-Music/stargazers)
[![Downloads](https://img.shields.io/github/downloads/madh3swaran/M-Music/total?style=for-the-badge&color=A855F7&labelColor=05070D&logo=android)](https://github.com/madh3swaran/M-Music/releases)
[![Release](https://img.shields.io/github/v/release/madh3swaran/M-Music?style=for-the-badge&color=00F5D4&labelColor=05070D&label=LATEST)](https://github.com/madh3swaran/M-Music/releases/latest)
[![Views](https://visitor-badge.laobi.icu/badge?page_id=madh3swaran.M-Music&left_color=05070D&right_color=38BDF8)](https://github.com/madh3swaran/M-Music)
[![License](https://img.shields.io/badge/LICENSE-GPL--3.0-EF4444?style=for-the-badge&labelColor=05070D&logo=gnu)](./LICENSE)

<br/>

<a href="https://github.com/madh3swaran/M-Music/releases/latest">
  <img src="https://img.shields.io/badge/DOWNLOAD%20BUILD%205%20APK-GITHUB%20RELEASES-00F0FF?style=for-the-badge&logo=github&logoColor=05070D" alt="Download APK"/>
</a>
&nbsp;&nbsp;
<a href="https://t.me/+P4u9eSIGmFoxZTk1">
  <img src="https://img.shields.io/badge/JOIN%20COMMUNITY-TELEGRAM-26A5E4?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram"/>
</a>

</div>

---

## ⚡ Interface Showcase

### ☀️ Light Theme (`M Light`)

**1. Home Library & Floating Tab Bar**
<p align="center">
  <img src="./screenshots/01-light-home.jpg" alt="M Music Light Theme - Home Library" width="280"/>
</p>

**2. Now Playing & Dewdrop SeekBar**
<p align="center">
  <img src="./screenshots/02-light-now-playing.jpg" alt="M Music Light Theme - Now Playing" width="280"/>
</p>

**3. Quick Player Menu**
<p align="center">
  <img src="./screenshots/03-light-player-menu.jpg" alt="M Music Light Theme - Player Menu" width="280"/>
</p>

**4. Settings & Audio Controls**
<p align="center">
  <img src="./screenshots/04-light-settings.jpg" alt="M Music Light Theme - Settings" width="280"/>
</p>

**5. Creator Card & Supported Formats**
<p align="center">
  <img src="./screenshots/05-light-creator-about.jpg" alt="M Music Light Theme - Creator and Formats" width="280"/>
</p>

---

### 🟣 Anime Dark Theme (`Shadow-Monarch Violet & Neon Cyan`)

**6. Anime Theme — Home Library & Cyber-Mecha Icons**
<p align="center">
  <img src="./screenshots/06-anime-home.jpg" alt="M Music Anime Dark Theme - Home Library" width="280"/>
</p>

**7. Anime Theme — Now Playing Console**
<p align="center">
  <img src="./screenshots/07-anime-now-playing.jpg" alt="M Music Anime Dark Theme - Now Playing" width="280"/>
</p>

---

## 🧠 Core Engineering & Highlights

- **Audiophile Playback Engine:** Media3 ExoPlayer + Jellyfin FFmpeg decoder supporting `44.1–384 kHz / 32-bit`, `DSD64–256`, `FLAC`, `ALAC`, `WAV`, `APE`, `WV`, `DSF`, `DFF`, `OPUS`, `OGG`, `AAC`, `M4A`, `MP3`, `WMA`, `AMR`, `MIDI`, `MKA`, `AIFF`, `TAK`, `TTA`.
- **Fluid Round-Filled UI:** Clean `0dp`-shadow cards, separate floating **Equalizer**, **Speed**, and **Sleep Timer** pods, surrounding active-tab pill indicator, and **7 Album Art Styles** (`Square`, `Rounded`, `Round`, `Old Radio`, `Vinyl Spin`, `Squircle`, `Framed`).
- **Inline Folder & Group Browsing:** Tap any folder, album, or artist to browse its tracks directly inside the main list.
- **File Manager Playback & Auto-Resume:** Open audio files directly from any file manager (`ACTION_VIEW` with `MediaMetadataRetriever` metadata) and automatically resume your last track on reopen.
- **Theme-Synced Wallpapers & Opacity Slider:** Adjust custom background transparency (`0–100%`), edit, or remove wallpapers anytime with automatic theme color sync.
- **In-App OTA Updater:** Compact bottom-anchored update sheet showing exact `.apk` download size (`MB`), live download progress, and automatic installer launch.
- **ARM64 Rust Native Core (`libmmusic_core.so`):** Compiled `cdylib` (`mmusic_rust/`) bridged via `RustCore` JNI.

---

## 🏗️ Architecture

```text
M Music (com.mady.mmusic • Version 5 / Build 5 • API 24–35)
├── mmusic_apk/        ── Android UI, Media3 ExoPlayer + FFmpeg, Smali & Material 3 XML
├── mmusic_rust/       ── ARM64 Rust native core (libmmusic_core.so)
├── screenshots/       ── Light Theme (01–05) & Anime Dark Theme (06–07)
├── CHANGELOG.md       ── Build-by-build release telemetry
└── README.md          ── Project documentation
```

---

## 🔗 Official Links

- **GitHub Releases:** https://github.com/madh3swaran/M-Music/releases
- **Telegram Channel:** https://t.me/+P4u9eSIGmFoxZTk1
- **Developer:** Mady (`@madh3swaran`) • **License:** GPL-3.0-or-later

<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:05070D,50:4C1D95,100:00F0FF&height=90&section=footer" width="100%" />
</div>
