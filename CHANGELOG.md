# 📝 M Music Changelog

<p align="center">
  <img src="./screenshots/02-now-playing.jpg" alt="M Music Now Playing" width="240"/>
  &nbsp;&nbsp;
  <img src="./screenshots/03-home-and-player.jpg" alt="M Music UI" width="240"/>
</p>

## 🚀 Build 2 (Latest)
- **Apple Music-Style Bottom Tab Bar**: Updated `cardFloatingTabs` (`28dp` corner radius, `56dp` height) with a pill active tab indicator (`bg_tab_pill_indicator`) and automatic even spacing.
- **Fluent In-App Theme Switching**: Disabled launcher alias toggling on theme change so switching between Dark, Light, Cartoon/Anime, and Custom themes happens smoothly inside Settings without exiting or restarting the app.
- **Electric Cyan & Gold Cartoon/Anime Theme**: Replaced pink accents with an attractive `#0F172A` / `#38BDF8` / `#FBBF24` palette and cleared tinting on all Cartoon/Anime playing icons (`NowPlayingActivity` & `SongAdapter`) so full-color icons render crisply.
- **Auto-Show Changelog on Update / First Install**: Incremented `versionCode` to `2` (`Build 2`) so `ChangelogBottomSheet` automatically appears on first install or after updating.
- **Touch & Interaction Animations**: Attached `AnimUtils.attachTouchBounce` to song list items and interactive controls.
- **Settings Cleanup**: Removed AI Smart Mix, moved **Supported Audio Formats** into the Version Info card, and added **Crossfade Playback**, **Dynamic Album Art Colour**, and **Instant Cache & Background Sync** switches.
- **Rust Native Core (`libmmusic_core.so`)**: Added compiled ARM64 Rust native library (`mmusic_rust/`) via `RustCore` JNI bridge.
- **Removed Synced Lyrics**: Removed `LyricsHelper` and synced lyrics UI.

## 🎵 Build 1
- Renamed package & app from `PixelMusic` (`com.mady.pixelmusic`) to **M Music** (`com.mady.mmusic`).
- Added persistent disk cache (`SongCacheHelper`) + fast background `MusicScanner` (skips `Android/` & hidden folders).
- Added Dynamic Album Art Colour (`DynamicColorHelper` via `Palette`) and live audio format + `Hz` badge via `MediaExtractor`.
- Added Configure Tabs in Settings, 3-dot player menu, flat song list, Material UI 2 round-filled app icon, and Android 7.0 – 17 (`minSdk 24`, `targetSdk 35`) compatibility.
