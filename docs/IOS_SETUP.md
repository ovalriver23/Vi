# iOS setup (device steps)

Everything in Dart is done. These remaining steps need a Mac with a full Xcode
install and a real iPhone, because they cannot be built or verified in this
environment.

## 1. Add the App Intent to the Xcode target

`ios/Runner/GetViWallpaperIntent.swift` exists but is not yet referenced by
`Runner.xcodeproj`. In Xcode:

1. Open `ios/Runner.xcworkspace`.
2. Right-click the `Runner` group → **Add Files to "Runner"…** →
   select `GetViWallpaperIntent.swift` → make sure **Target: Runner** is ticked.
3. Build once (⌘B). The intent requires iOS 16, which is already the deployment
   target.

This exposes **Get Vi wallpaper** in the Shortcuts app.

## 2. Photo permission

`Info.plist` already has `NSPhotoLibraryUsageDescription`. image_picker on
iOS 16 uses the system photo picker, so no extra entitlement is needed.

## 3. Run on the iPhone

```bash
flutter run --release -d <iphone>
```

In the app: open **Settings → Change background**, pick a photo, add a few
tasks. The generator writes `<Documents>/wallpapers/YYYY-MM-DD.png` (today plus
the next six days).

## 4. Create the two Shortcuts automations

The in-app guide (**Settings → Set up lock screen (iOS)**) has the exact steps.
Summary:

- **When Vi is closed**: Automation → App → Vi → *Is Closed* →
  `Get Vi wallpaper` → `Set Wallpaper` (Lock Screen) → *Run Immediately* on.
- **Every morning (00:05)**: Automation → Time of Day → 00:05 → same two actions.

## 5. Verify

- Edit a task, close Vi → the lock screen updates within a moment.
- The next morning (or after changing the device date past midnight) the
  highlighted day has moved.
- The in-app **Test it** button confirms today's image exists.

## Known limits / follow-ups

- The generator reloads the background image once per day rendered (7×). Fine
  for now; can be cached per run later.
- Task edits in *next* week do not trigger a regeneration until the next change
  or launch (the change trigger watches the current week only).
