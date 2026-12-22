<div align="center">

# 🎵 M Music

**A fast, lightweight, offline all-format music player for Android 7 – 17**

[![Platform](https://img.shields.io/badge/Android-7.0%20--%2017%20(API%2024%2B)-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://developer.android.com)
[![Version](https://img.shields.io/badge/Version-Build%201-651FFF?style=for-the-badge)](./M_Music_Changelog.md)
[![Package](https://img.shields.io/badge/Package-com.mady.mmusic-3D5AFE?style=for-the-badge)](#)
[![Engine](https://img.shields.io/badge/Audio-Media3%20%2B%20FFmpeg-00B0FF?style=for-the-badge)](#)
[![License](https://img.shields.io/badge/License-GPL--3.0-FF5CA8?style=for-the-badge)](#license)

</div>

---

## ✨ Highlights

- **🎨 Modern Material UI & Floating Navigation**
  - Clean, distraction-free home header with a round-filled Material UI 2 music app icon.
  - **Floating rounded bottom tab bar** that automatically fills and balances spacing when tabs are enabled or disabled.
  - Flat, borderless song list rows without cluttered rounded boxes.
- **🌸 Enhanced Anime / Cartoon Theme**
  - Midnight-violet & neon sakura-pink pop-art palette (`#130D24`, `#FF5CA8`, `#38BDF8`).
  - **17 full-color cartoon/anime icons** across tabs, playback controls, and song items when the Anime/Cartoon theme is active.
  - Built-in **Themes & Theme Studio** inside Settings (Dark, Light, Anime/Cartoon, plus custom themes & backgrounds).
- **🎧 Audiophile-Ready Playback**
  - Displays **live audio format & sample rate (`Hz`)** directly under the playing track (e.g., `FLAC • 48000 Hz`, `MP3 • 44100 Hz`).
  - All-format offline playback powered by **Media3 + FFmpeg** (`FLAC`, `ALAC`, `OPUS`, `WAV`, `MP3`, `AAC`, `APE`, `WV`, `DSF`, `MIDI`, and more).
  - **3-Dot Player Menu**: Quick access to Equalizer & Bass Boost, Sleep Timer, Playback Speed, Audio & App Settings, and Track Details.
- **⚙️ Customizable Tabs & Controls**
  - **Configure Tabs** inside Settings to show/hide `Songs`, `Albums`, `Artists`, `Folders`, and `Favorites`.
  - Gapless playback, skip silence, pause on headset unplug, vinyl spin animation, and minimum track duration filter.

---

## 📦 Repository Contents

| File / Folder | Description |
| :--- | :--- |
| [`M_Music.apk`](./M_Music.apk) | Signed release APK (`Build 1`, Android 7.0 – 17) |
| [`M_Music_Changelog.md`](./M_Music_Changelog.md) | Detailed changelog for `Build 1` |
| [`M_Music_Source.zip`](./M_Music_Source.zip) | Full decompiled & modified project source |
| `source/` | Extracted project files (`AndroidManifest.xml`, `res/`, `smali*`) |

---

## 📲 Installation

1. Download [`M_Music.apk`](./M_Music.apk) on your Android device (Android 7.0 / API 24 or higher).
2. Allow **"Install unknown apps"** when prompted and tap **Install**.
3. Grant audio storage permission on first launch to scan your local music library.

> **Note:** `M Music` uses package ID `com.mady.mmusic`, so it can be installed cleanly alongside other music players.

---

## 🛠️ Upload to GitHub via Termux

```bash
pkg update && pkg install git unzip
termux-setup-storage

mkdir -p ~/m-music && cd ~/m-music
unzip /sdcard/apps/M_Music_Source.zip -d ./source
cp /sdcard/apps/M_Music.apk ./M_Music.apk
cp /sdcard/apps/M_Music_Changelog.md ./M_Music_Changelog.md
cp /sdcard/apps/README.md ./README.md

git init && git branch -M main
git add .
git commit -m "M Music Build 1"
git remote add origin https://github.com/YOUR_USERNAME/M-Music.git
git push -u origin main
```

---

## 📄 License

Licensed under **GPL-3.0**. See the in-app **Settings → License** section for details.
