<div align="center">

# 🎵 M Music

**A fast, lightweight, offline all-format music player for Android 7.0 – 17**

[![Platform](https://img.shields.io/badge/Android-7.0%20--%2017%20(API%2024%2B)-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://developer.android.com)
[![Version](https://img.shields.io/badge/Version-Build%202-38BDF8?style=for-the-badge)](./CHANGELOG.md)
[![Package](https://img.shields.io/badge/Package-com.mady.mmusic-3D5AFE?style=for-the-badge)](#)
[![Engine](https://img.shields.io/badge/Audio-Media3%20%2B%20FFmpeg%20%2B%20Rust-FBBF24?style=for-the-badge)](#)
[![License](https://img.shields.io/badge/License-GPL--3.0-651FFF?style=for-the-badge)](#license)

</div>

---

## 📸 Screenshots

<p align="center">
  <img src="./screenshots/03-home-and-player.jpg" alt="M Music Home & Player" width="280"/>
  &nbsp;&nbsp;
  <img src="./screenshots/02-now-playing.jpg" alt="M Music Dynamic Colour Now Playing" width="280"/>
</p>

<p align="center">
  <img src="./screenshots/01-features.jpg" alt="M Music Features" width="580"/>
</p>

---

## ✨ Highlights

- **🍎 Apple Music-Style Floating Bottom Bar**
  - Sleek frosted floating pill navigation bar (`28dp` corner radius) with an active pill highlight and automatic spacing when tabs (`Songs`, `Albums`, `Artists`, `Folders`, `Favorites`) are toggled in Settings.
- **🎨 Dynamic Colour Now Playing**
  - Extracts dominant & vibrant colors from your album art (`Palette`) in real time, adapting the player background, play button, seekbar, and format badge.
- **⚡ Instant Startup & Fast Background Sync**
  - Persistent disk cache (`songs_cache.json`) loads your entire music library immediately on launch with zero loading delay while syncing silently in the background.
- **🎧 Audiophile-Grade Offline Playback**
  - Powered by **Media3 ExoPlayer + FFmpeg** (`FLAC`, `ALAC`, `OPUS`, `WAV`, `MP3`, `AAC`, `APE`, `WV`, `DSF`, `MIDI`, and 20+ formats).
  - Live **format & sample rate (`Hz`)** badge under the playing track, plus Gapless Playback, Crossfade Playback, Equalizer & Bass Boost, Sleep Timer, and Playback Speed.
- **🌟 Electric Cyan & Gold Cartoon/Anime Theme**
  - Crisp `#0F172A` / `#38BDF8` / `#FBBF24` Cartoon/Anime palette with 17 full-color cartoon icons, fluent in-app theme switching (no app restart/jump-back), and springy touch-bounce animations.
- **🦀 Rust Native Core (`libmmusic_core.so`)**
  - Includes an ARM64 Android Rust `cdylib` (`mmusic_rust/`) loaded via `RustCore` JNI bridge.

---

## 📦 Contents

| Item | Description |
| :--- | :--- |
| `M_Music.apk` | Signed release APK (`Build 2`, Android 7.0 – 17) |
| `CHANGELOG.md` | Full release & build changelog |
| `README.md` | Project documentation & screenshots |
| `screenshots/` | App UI & feature showcase screenshots |
| `mmusic_rust/` | Rust native core crate (`Cargo.toml`, `src/lib.rs`) |

---

## 📄 License

Licensed under **GPL-3.0**.
