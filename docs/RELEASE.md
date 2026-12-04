# Release checklist — App Store (iOS)

Vi is iOS-only for v1. These are the steps to ship it. Code and tests are done;
the items here need a Mac with Xcode, an Apple Developer account, and your own
assets.

## 0. One-time accounts

- Enroll in the **Apple Developer Program** ($99/year) — required to submit.
- Create the app record in **App Store Connect** with bundle id
  `com.ovalriver23.vi`.

## 1. Version and build number

`pubspec.yaml` → `version: 1.0.0+1` (`<marketing>+<build>`). Bump the build
number (`+2`, `+3`, …) for every upload; bump the marketing version for each
public release.

## 2. App icon and splash

Add `assets/icon/vi_icon.png` (1024×1024, no alpha), then:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create   # optional, brands the launch screen
```

## 3. App Intent in the Xcode target

Add `ios/Runner/GetViWallpaperIntent.swift` to the Runner target (see
`docs/IOS_SETUP.md`). Not needed just to run, but required for the lock-screen
feature to work.

## 4. Signing

In Xcode → Runner target → **Signing & Capabilities**: pick your Team and let
Xcode manage signing. For a store build you need a Distribution certificate and
an App Store provisioning profile (Xcode can create these). **Never commit
certificates, keys, or provisioning profiles** — they are already covered by
`.gitignore`.

## 5. Build

```bash
flutter build ipa --release
```

Open the generated archive in Xcode Organizer (or use Transporter) and upload
to App Store Connect.

## 6. App Store Connect metadata

- Name, subtitle, description, keywords, promotional text — see
  `docs/STORE_LISTING.md` (English + Turkish).
- **Localizations:** add English (US) and Turkish; paste the matching copy.
- **Category:** Productivity. **Age rating:** 4+.
- **Privacy policy URL:** host `docs/PRIVACY.md` (e.g. GitHub Pages) and link it.
- **App Privacy ("nutrition label"):** select **Data Not Collected** — Vi stores
  everything locally and has no accounts, servers, analytics, or tracking.
- **Screenshots (6.7" iPhone required):** plan screen, the add/edit sheet, the
  lock-screen preview, settings. Capture them on the iOS 27 Simulator.

## 7. Submit

Attach the build, fill "What's New", and submit for review. First reviews
usually take a day or two.

## Pre-submit sanity

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test                 # includes golden tests locally
flutter build ipa --release
```
