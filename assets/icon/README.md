# App icon

Put the app icon here as **`vi_icon.png`**, a square **1024×1024** PNG with no
transparency (App Store rejects alpha channels).

Then generate the iOS icon set:

```bash
dart run flutter_launcher_icons
```

Optionally brand the launch screen with the same image by adding
`image: assets/icon/vi_icon.png` under `flutter_native_splash:` in `pubspec.yaml`
and running:

```bash
dart run flutter_native_splash:create
```

Both commands rewrite files under `ios/`, so build once in Xcode afterwards to
confirm everything is in place.
