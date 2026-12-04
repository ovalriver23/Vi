import 'package:vi/core/local_date.dart';

/// Applies the freshly generated images to the lock screen. Implementations are
/// platform-specific; keeping it behind an interface is what lets the generator
/// stay cross-platform (open question: Android returns in a later phase).
abstract interface class WallpaperSetter {
  /// Called after the day images have been written. [todayImagePath] is the
  /// file the lock screen should currently show, and [today] its date.
  Future<void> apply({
    required String todayImagePath,
    required LocalDate today,
  });
}

/// iOS cannot set the wallpaper from inside the app: a one-time Shortcuts
/// automation reads today's image through the App Intent instead. Writing the
/// files is therefore the whole job, so this implementation does nothing.
class IosWallpaperSetter implements WallpaperSetter {
  const new();

  @override
  Future<void> apply({
    required String todayImagePath,
    required LocalDate today,
  }) async {}
}
