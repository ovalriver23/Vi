import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallpaper_settings.freezed.dart';

/// How the task text on the lock screen picks its color.
enum TextBrightness {
  /// Always dark text (for light backgrounds).
  dark,

  /// Always light text (for dark backgrounds).
  light,

  /// Sample the background brightness behind the grid and choose per render.
  auto,
}

/// User choices that shape the lock-screen wallpaper. Stored as a single row
/// (see the settings table); changing any field must trigger a regeneration.
@freezed
abstract class WallpaperSettings with _$WallpaperSettings {
  const factory({
    /// Number of day columns, 5–7.
    @Default(7) int daysShown,

    /// First weekday of the week, in `DateTime` terms (1 = Monday). v1 UI keeps
    /// this at Monday, but the model supports changing it.
    @Default(DateTime.monday) int weekStart,

    /// Path to the cropped background copy in app documents, null until setup.
    String? backgroundPath,

    @Default(TextBrightness.auto) TextBrightness textBrightness,

    /// Card background opacity on the lock screen, 0–1.
    @Default(0.75) double cardOpacity,

    /// True once the user has finished the first-launch onboarding.
    @Default(false) bool onboardingDone,
  }) = _WallpaperSettings;

  const new _();

  /// Setup is complete once a background image has been chosen.
  bool get hasBackground => backgroundPath != null;
}
