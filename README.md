# Liquid Music

A Flutter music player using Cupertino widgets, Material widgets, and a custom `LiquidGlass` widget. It does not depend on the experimental `liquid_glass_renderer` package.

## Features

- Glassmorphism / liquid-glass UI
- Cupertino + Material widgets
- Local demo audio
- Play / pause / next / previous
- Seek bar
- Shuffle
- Repeat off / all / one
- Favorites
- Playlist
- Search
- Import audio files with `file_picker`
- Android and Web support
- Separate files in `lib/`

## Requirements

Flutter 3.38+ recommended, Dart 3.6+, Java 17 for Android.

## Run

```bash
flutter clean
flutter pub get
flutter analyze
flutter run
```

For Edge:

```bash
flutter run -d edge
```

Open the folder containing `pubspec.yaml` in Android Studio.
