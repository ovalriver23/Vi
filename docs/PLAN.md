# Vi — product spec and roadmap

## 1. What Vi is

Vi is a to-do / weekly planner app. The user adds, edits, deletes and completes
tasks inside the app. Vi then shows the week's plan on the phone's **lock screen**,
drawn on top of the user's own wallpaper.

- The lock screen clock and date stay the phone's own. Vi only adds the plan.
- Tasks live only inside Vi (local database). There is no Google / Apple Calendar
  integration in version 1.
- Platforms: iOS only for version 1, built with Flutter. Android is out of scope
  for v1 (see Decision log); the code stays cross-platform so it can return later.

## 2. How it works (the core mechanism)

Neither iOS nor Android lets an app draw freely over the lock screen, and neither
lets an app read the current wallpaper. So Vi works like this:

1. During first setup the user picks their wallpaper photo from the gallery
   **once**. Vi crops it to the screen's aspect ratio and keeps its own copy.
2. Whenever tasks or settings change, Vi renders a new image: the stored
   background + the weekly plan, at the phone's exact screen resolution.
3. That image becomes the lock screen wallpaper:
   - **Android:** Vi sets it directly with `WallpaperManager` (lock screen only).
   - **iOS:** apps cannot set wallpapers, so Vi exposes the image through an
     App Intent. A one-time Shortcuts automation ("Get Vi wallpaper" → "Set
     Wallpaper") applies it when the user closes Vi and once after midnight.
4. Because "today" moves every day, the image must also refresh after midnight
   even when no task changed.

### Pre-rendering for iOS

On iOS the App Intent must not render anything; it only returns a ready file.
So every time Vi regenerates, it renders **7 images**: one for today and one for
each of the next 6 days, each showing the week that contains that day with that
day highlighted. Files: `<documents>/wallpapers/YYYY-MM-DD.png`. The intent returns
today's file, or the newest existing one if today's is missing. Old files are
deleted on each regeneration. Android uses the same renderer but only needs
today's image.

## 3. Decisions already made

| Topic | Decision |
|---|---|
| Name | Vi |
| Framework | Flutter, iOS + Android |
| Data | Local only (drift / SQLite), no accounts, no backend |
| Wallpaper source | User picks it once from the gallery; "Change background" in settings |
| Lock screen content | The week's plan |
| Week | Monday to Sunday |
| Days shown | Configurable in settings, 5 to 7, default 7 |
| Completed tasks | Shown with strikethrough on the lock screen |
| Lock screen clock / date | Left to the operating system |
| Drawing | One `CustomPainter` used for both preview and export |
| Week start setting | Model supports it; v1 UI fixed to Monday |

## 4. Open questions (ask the user when the task is reached)

1. When fewer than 7 days are shown, which days? Monday–Friday (fixed) or
   "today + next N−1 days"? Tentative default: Monday–Friday.
2. Inside one day, order: timed tasks by start time first, then untimed tasks
   by manual order? Or untimed first? Tentative default: timed first.
3. Maximum task cards per column before showing "+N more". Tentative: 5, to be
   tuned after seeing it on real phones.
4. Should past days of the current week look dimmed on the lock screen?
5. App language at launch: Turkish, English, or both?

## 5. Data model

### `LocalDate` (core value type)

A date with no time and no time zone: year, month, day. Stored in the database as
an integer `yyyymmdd` (for example `20261130`) so it is readable and sortable.
Provides: `today()`, `addDays`, `weekday`, `startOfWeek(weekStart)`, comparison,
`toDbInt` / `fromDbInt`, formatting. Fully unit-tested, including month and year
boundaries and leap years.

### `Task`

| Field | Type | Notes |
|---|---|---|
| `id` | String (uuid) | Primary key |
| `title` | String | Required, trimmed, not empty |
| `day` | LocalDate | Stored as int `yyyymmdd` |
| `startMinute` | int? | Minutes since midnight, 0–1439. Null = no time |
| `endMinute` | int? | Must be > `startMinute` if both set |
| `colorIndex` | int | Index into the app palette, not a raw color, so themes can change |
| `isDone` | bool | Default false |
| `sortOrder` | int | Manual order for untimed tasks |
| `createdAt` | DateTime | |
| `updatedAt` | DateTime | |

Why not `DateTime` for the day: time zones and daylight saving shifts cause
off-by-one-day bugs in planners. A planner only cares about "Tuesday at 14:00 on
this phone".

### `WallpaperSettings`

| Field | Type | Default |
|---|---|---|
| `daysShown` | int (5–7) | 7 |
| `weekStart` | weekday | Monday |
| `backgroundPath` | String? | Null until setup is done |
| `textBrightness` | light / dark / auto | auto |
| `cardOpacity` | double | ~0.75, tuned visually |

Stored in drift as a single-row table (or a small key-value table). Changes to
settings must also trigger regeneration.

### Palette

5–6 soft colors (blue, yellow, green, peach, lavender, grey) defined once in the
theme. Cards use them with transparency on the lock screen.

## 6. Lock screen layout (WallpaperPainter)

Input: background image, `WallpaperSettings`, the week's tasks, the highlighted
day, the output size in physical pixels and the device pixel ratio.

Layout, top to bottom:
- **Top safe zone**: left empty for the system clock and date. Defined as a
  fraction of screen height with separate constants for iOS and Android, tuned on
  real devices (iOS clocks can be large).
- **Week grid**: one column per shown day. Column width is calculated from the
  screen width and `daysShown`.
  - Header: short day name and date number. Today's header is highlighted.
  - Task cards: time range (if any) on one line, title on one or two lines,
    ellipsized. Card color from `colorIndex`, semi-transparent.
  - Completed tasks: strikethrough text, reduced opacity.
  - Overflow: after the maximum number of cards, a "+N" label.
- **Bottom safe zone**: left empty for the flashlight / camera buttons and the
  home indicator.

Readability: cards are semi-transparent with rounded corners. Text color follows
`textBrightness`; "auto" samples the background brightness behind the grid. No
blur in v1 (can be added later with `saveLayer` + `ImageFilter.blur`).

Text is drawn with `TextPainter`. Sizes scale with the device pixel ratio so the
image looks the same on all densities.

## 7. Roadmap

Each phase ends with something that runs. Tick boxes as tasks are completed.

### Phase 0 — Project setup (`phase-0-setup`)

- [x] `flutter create --org com.ovalriver23 --project-name vi .` in the repo root
- [x] Set Android `minSdk` 24 and iOS deployment target 16.0
- [x] Add approved packages to `pubspec.yaml`
- [x] `analysis_options.yaml` with `very_good_analysis`
- [x] Create the folder structure from CLAUDE.md with placeholder files
- [x] `ProviderScope`, `go_router` with an empty Plan screen and Settings screen
- [x] App theme (light and dark) with the palette
- [x] Simple strings file for user-facing text
- [x] `README.md`: what Vi is, how to run, how to test
- [x] `.gitignore` reviewed (build outputs, keystores, `.env`)
- [x] GitHub Actions workflow on push and pull request: `flutter pub get`,
      `dart format --set-exit-if-changed .`, `flutter analyze`, `flutter test`

Done when: the app launches on Android (and iOS if a Mac is available), shows an
empty Plan screen, and CI is green on GitHub.

### Phase 1 — Tasks (`phase-1-tasks`)

- [x] `LocalDate` type with full unit tests
- [x] Time helpers: minutes ↔ "HH:mm", validation
- [x] `Task` model (freezed)
- [x] drift database and `tasks` table, with a schema version and migration setup
- [x] `TaskRepository`: `watchWeek(weekStart)`, `watchDay(day)`, `add`, `update`,
      `delete`, `toggleDone`, `reorder`
- [x] Repository tests with an in-memory database
- [x] Task ordering logic (per open question 2) with tests
- [x] Plan screen: week header Monday–Sunday, switch to previous / next week,
      jump to today, select a day, list that day's tasks
- [x] Add / edit bottom sheet: title, day, optional start and end time, color
- [x] Delete (swipe with undo) and toggle done (checkbox, strikethrough)
- [x] Empty states ("Nothing planned")
- [x] Widget tests for adding, editing, completing and deleting a task

Done when: the user can manage a full week of tasks on a real phone, data
survives app restarts, all tests pass.

### Phase 2 — Wallpaper rendering (`phase-2-rendering`)

- [x] `WallpaperSettings` model, storage and repository
- [x] Background setup: pick image, crop to screen aspect ratio ("cover"), save
      a copy in app documents
- [x] Screen size helper: physical pixel size and pixel ratio of the device
- [x] `WallpaperPainter` following section 6
- [x] `WallpaperRenderer`: paints with `PictureRecorder` and exports a PNG of any
      size, without the image being on screen
- [x] Preview screen that shows the painter live with the current tasks
- [x] Settings: days shown (5–7), text brightness, card opacity, change background
- [x] Golden tests: small and large phone, 5 and 7 days, with completed tasks
      and an overflowing day
- [x] Ask open questions 1, 3 and 4 and apply the answers

Done when: the preview looks right, a PNG can be exported and inspected, goldens
are committed.

### Phase 3 — iOS (`phase-3-ios`)  — requires a Mac with Xcode

- [x] `WallpaperSetter` interface in Dart
- [x] `WallpaperGenerator`: watches tasks and settings, debounces about one
      second, renders 7 images (today + 6 days) into `<documents>/wallpapers/`,
      deletes old ones, calls the setter
- [x] Regenerate on app start and when the app returns to the foreground if the
      date changed
- [x] Swift App Intent `GetViWallpaperIntent` that returns today's PNG as a file
      (fallback: newest existing), with `openAppWhenRun = false` — written in
      `ios/Runner/GetViWallpaperIntent.swift`; must be added to the Xcode target
- [x] `AppShortcutsProvider` so the action appears in the Shortcuts app — written
      in the same file
- [x] In-app setup guide: step-by-step screens for creating the two automations
      ("When Vi is closed" and "Time of day, 00:05") with "Set Wallpaper → Lock
      Screen" and "Run Immediately" turned on
- [x] "Test it" button in the guide that checks an image exists for today
- [x] Handle errors (missing background, no image for today) with a clear
      message in the app
- [ ] Test on a real iPhone — pending device + Xcode (see `docs/IOS_SETUP.md`)

Done when: on an iPhone, closing Vi after editing a task updates the lock
screen, and the next morning shows the new day highlighted. (Dart + Swift code
complete; on-device verification is the only remaining step.)

### Phase 4 — Android (`phase-4-android`) — OUT OF SCOPE FOR v1

Deferred until an Android test device is available (see Decision log 2026-12-04).
The shared code is written to stay cross-platform so this phase can be picked up
later without rework.

- [ ] Kotlin `WallpaperChannel`: method `setLockScreenWallpaper(path)` using
      `WallpaperManager.setStream(..., FLAG_LOCK)`; `SET_WALLPAPER` permission
- [ ] Android `WallpaperSetter` implementation; on Android the generator only
      renders today's image
- [ ] Midnight refresh with `workmanager`: a one-off task scheduled for just after
      midnight that renders and sets the image, then schedules the next one
- [ ] Handle Android errors (permission problems) with a clear message in the app
- [ ] Test on at least one real Android phone; note manufacturer quirks
      (Xiaomi / Huawei background limits) in the README

Done when: on an Android phone, editing a task updates the lock screen within a
few seconds, and the highlighted day moves after midnight without opening the app.

### Phase 5 — Polish and release prep (`phase-5-polish`)

- [x] First-launch onboarding: what Vi does → pick background → platform setup
- [x] App icon and splash screen — `flutter_launcher_icons` / `flutter_native_splash`
      configured; drop `assets/icon/vi_icon.png` and run the generators
- [x] Localization: Turkish and English (per open question 5) — gen-l10n ARB,
      follows the device locale
- [ ] Accessibility pass: text scaling in the app, contrast checks
- [x] Privacy text for photo access; privacy policy page — `Info.plist`,
      in-app privacy page, and `docs/PRIVACY.md`
- [x] Store listing texts (EN + TR) in `docs/STORE_LISTING.md`; screenshots
      still to be captured on a device/simulator
- [ ] Release builds and signing — steps in `docs/RELEASE.md`; needs an Apple
      Developer account

## 8. Later (not in version 1)

- Repeating tasks ("Gym every Monday")
- Reminder notifications
- Google Calendar / phone calendar import (read-only first)
- Backup and sync between devices
- Small native lock screen widget ("next task") via WidgetKit / Android
- Background blur behind the grid, more themes and layouts
- True Android live wallpaper

## 9. Decision log

Record every change to this plan here, with the date and a one-line reason.

- 2026-11-28 — Initial plan written.
- 2026-11-30 — `public_member_api_docs` lint turned off: Vi is an app, not a
  published package; doc comments on every public member are noise.
- 2026-11-30 — Phases 3 and 4 swapped: iOS first, then Android. The user's own
  phone is an iPhone, so Vi can be used daily sooner. The shared parts
  (`WallpaperSetter`, `WallpaperGenerator`, foreground regeneration) moved
  into the iOS phase.
- 2026-12-04 — Android dropped from v1: the user has no Android device to test
  on, so Phase 4 is out of scope. The app targets iOS only for now. Code stays
  cross-platform (the `WallpaperSetter` interface keeps the native part isolated)
  so Android can return later. The `android/` folder is kept in the repo for now.
- 2026-12-04 — Open question 2 answered: within a day, timed tasks come first
  (sorted by start time), then untimed tasks (by manual sort order). Ties break
  by `createdAt` then `id` for a stable order. See `task_ordering.dart`.
- 2026-12-04 — Phase 3 Dart + Swift code complete without a device: the
  `WallpaperGenerator`, triggers, setup guide and the Swift App Intent are all
  written. The Swift file is not yet in the Xcode target and nothing is verified
  on hardware; `docs/IOS_SETUP.md` lists the remaining device steps.
- 2026-12-05 — Open question 5 answered: the app ships in both Turkish and
  English and follows the device locale (Turkish phone → Turkish, otherwise
  English). Implemented with `flutter gen-l10n`; wallpaper day/month names live
  in `core/calendar_names.dart` so the context-free painter and generator can
  still localize.
- 2026-12-04 — Open questions 1, 3, 4 answered for the wallpaper layout:
  (1) when fewer than 7 days are shown they are Monday-fixed (5 = Mon–Fri,
  6 = Mon–Sat); (3) at most 5 task cards per day column, then a "+N" label;
  (4) past days of the current week are drawn dimmed on the lock screen.
