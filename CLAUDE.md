# Vi — instructions for Claude Code

Vi is a Flutter to-do / weekly planner app for iOS and Android whose main feature is
showing the user's weekly plan on the phone's lock screen, drawn on top of their own
wallpaper. The full product spec and the phase-by-phase roadmap are in
`docs/PLAN.md`. Read it before starting any work.

- Repository: https://github.com/ovalriver23/Vi
- Package / bundle id: `com.ovalriver23.vi`
- Main branch: `main`

## How to work in this repo

1. Work phase by phase, in the order given in `docs/PLAN.md`. Do not start a phase
   before the previous one meets its "Done when" criteria.
2. Before starting a task, tell the user briefly what you are about to do. After
   finishing it, summarize what changed.
3. Tick the checkbox for each finished task in `docs/PLAN.md` in the same commit
   as the work.
4. If something in the plan turns out to be wrong or impossible, stop and explain
   it to the user instead of silently working around it. Record any agreed change
   in the "Decision log" section of `docs/PLAN.md`.
5. Questions listed under "Open questions" in `docs/PLAN.md` must be asked to the
   user when the related task is reached. Do not decide them alone.
6. Do not add packages outside the approved list below without asking the user.

## Commands

```bash
flutter pub get                                          # install dependencies
dart run build_runner build --delete-conflicting-outputs # regenerate drift / freezed / riverpod code
dart format .                                            # format
flutter analyze                                          # lints, must be clean
flutter test                                             # unit, widget and golden tests
flutter test --update-goldens                            # only when a visual change is intended
```

Before every commit: `dart format .`, `flutter analyze` (zero issues) and
`flutter test` (all green). Never commit failing code to `main`.

## Tech stack (approved packages)

- State management: `flutter_riverpod` (+ `riverpod_annotation`, `riverpod_generator`)
- Database: `drift` + `drift_flutter` (local SQLite, no backend, no accounts)
- Navigation: `go_router`
- Models: `freezed` + `json_annotation` where useful
- Background work (Android): `workmanager`
- Files and images: `path_provider`, `image_picker`
- IDs: `uuid`
- Dev: `build_runner`, `drift_dev`, `freezed`, `very_good_analysis`, `mocktail`

Native code: Kotlin on Android, Swift on iOS, connected to Dart with a
`MethodChannel` named `vi/wallpaper`.

## Architecture

Feature-first folders, each feature split into three light layers. Do not add
use-case classes for every action; it is overkill for this app.

```
lib/
  main.dart
  app/                    app widget, router, theme
  core/                   LocalDate, time helpers, shared widgets, constants
  features/
    tasks/
      data/               drift tables, database, TaskRepository
      domain/             Task model, value types
      presentation/       screens, widgets, Riverpod controllers
    wallpaper/
      domain/             WallpaperSettings, layout constants
      rendering/          WallpaperPainter, WallpaperRenderer (export to PNG)
      platform/           WallpaperSetter interface + Android / iOS implementations
      application/        WallpaperGenerator (watches tasks, regenerates images)
      presentation/       setup, preview and settings screens
    settings/
android/app/src/main/kotlin/...   WallpaperChannel.kt
ios/Runner/                       App Intent + MethodChannel handler (Swift)
test/                             mirrors lib/ structure
test/goldens/                     golden images for WallpaperPainter
```

Rules:
- Widgets only display state and call controller methods. No database or file
  access from widgets.
- Controllers (Riverpod notifiers) talk to repositories and services.
- Repositories are the only code that touches drift.
- `WallpaperPainter` is the single source of truth for what the lock screen looks
  like. The in-app preview and the exported PNG must both use it.
- No screen ever calls "update wallpaper" manually. `WallpaperGenerator` reacts
  to changes in tasks and settings on its own.

## Code style

- Follow Effective Dart. `very_good_analysis` lints are on; fix warnings, do not
  silence them with `// ignore` unless there is a written reason next to it.
- Immutable models: `final` fields, `copyWith`, value equality (use `freezed`).
- Small widgets: if a `build` method gets long, split it into private widgets.
- Clear names that say what a thing does: `TaskRepository`, `WallpaperGenerator`,
  `PlanScreen`. No `Helper`, `Manager`, `Utils2`.
- Dates: never store a full `DateTime` for a task's day. Use the `LocalDate`
  type from `core/` and store minutes since midnight for times (see PLAN.md).
- All user-facing strings go through one place (a simple strings file for now)
  so localization (Turkish + English) can be added later without hunting.
- Comments explain *why*, not *what*.
- Prefer `const` constructors wherever possible.

## Testing

- Unit tests: `LocalDate`, week calculations, task ordering, `TaskRepository`
  (use an in-memory drift database).
- Widget tests: main flows of the plan screen and the edit sheet.
- Golden tests: `WallpaperPainter` with fixed sample data, at least one small
  and one large phone size, and with 5 and 7 days shown.
- Every bug fix comes with a test that would have caught it.

## Git

- One branch per phase: `phase-0-setup`, `phase-1-tasks`, `phase-2-rendering`,
  `phase-3-ios`, `phase-4-android`, `phase-5-polish`. Open a pull request to
  `main` when a phase is done.
- Small commits, one logical change each.
- Conventional Commits, in English: `feat: add task repository`,
  `fix: strike through completed tasks`, `test: add painter goldens`,
  `chore: configure lints`, `docs: update plan`, `refactor: ...`.
- Push after each finished task so work is never only local.
- Never commit secrets, keystores, signing files or `.env` files.
