# Vi

Vi is a weekly planner for Android and iOS. You add, edit and complete tasks
in the app, and Vi draws the week's plan on your phone's **lock screen**, on
top of your own wallpaper. The system clock and date stay as they are.

Tasks are stored only on the device. There are no accounts and no backend.

> Status: early development. See [`docs/PLAN.md`](docs/PLAN.md) for the spec
> and the phase-by-phase roadmap.

## How it works

Neither Android nor iOS lets an app draw over the lock screen, so Vi renders
an image (your background + the week's plan) and sets it as the lock screen
wallpaper:

- **Android:** set directly with `WallpaperManager`.
- **iOS:** exposed through an App Intent and applied by a Shortcuts
  automation that the in-app guide helps you create.

## Requirements

- Flutter (stable channel) — see the version pinned in
  [`.github/workflows/ci.yml`](.github/workflows/ci.yml)
- Android: Android Studio or the Android SDK, a device or emulator with
  Android 7.0 (API 24) or newer
- iOS: a Mac with Xcode, a device or simulator with iOS 16 or newer

## Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # once code generation is in use
flutter run
```

## Test

```bash
dart format .        # format
flutter analyze      # lints, must report zero issues
flutter test         # unit, widget and golden tests
```

`flutter test --update-goldens` regenerates golden images. Use it only when a
visual change to the lock screen is intended.

CI runs formatting, analysis and tests on every push and pull request.

## Project layout

```
lib/
  app/        app widget, router, theme, palette
  core/       shared types (LocalDate, time helpers), strings
  features/
    tasks/      task data, models and the plan screen
    wallpaper/  lock screen rendering and platform integration
    settings/   settings screen
docs/PLAN.md  product spec, roadmap and decision log
CLAUDE.md     working rules for the AI coding assistant
```
