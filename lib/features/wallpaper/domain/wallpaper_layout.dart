import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';

/// Which operating system the wallpaper is drawn for. Only affects the top
/// safe zone: iOS lock-screen clocks are taller than Android's.
enum WallpaperPlatform { ios, android }

/// Fixed numbers that shape the lock-screen layout. Fractions are of the output
/// height/width so the look is the same on every screen size and density.
abstract final class WallpaperLayout {
  /// Most task cards drawn in one day column before collapsing into "+N".
  static const maxCardsPerDay = 5;

  /// Empty band at the top for the system clock and date.
  static const iosTopSafeFraction = 0.22;
  static const androidTopSafeFraction = 0.15;

  /// Empty band at the bottom for the flashlight / camera and home indicator.
  static const bottomSafeFraction = 0.12;

  /// Side padding around the whole week grid, as a fraction of width.
  static const gridSidePaddingFraction = 0.04;

  /// Gap between day columns, as a fraction of width.
  static const columnGapFraction = 0.015;

  /// Opacity applied to past days of the current week (open question 4).
  static const pastDayOpacity = 0.45;

  static double topSafeFraction(WallpaperPlatform platform) =>
      switch (platform) {
        WallpaperPlatform.ios => iosTopSafeFraction,
        WallpaperPlatform.android => androidTopSafeFraction,
      };
}

/// The days to draw for the week that contains [day].
///
/// Open question 1 is answered Monday-fixed: a shorter week always starts on
/// the week's first day, so 5 days = Mon–Fri and 6 days = Mon–Sat. [daysShown]
/// is clamped to 1–7 defensively.
List<LocalDate> visibleDaysForWeekOf(
  LocalDate day, {
  required int daysShown,
  int weekStart = DateTime.monday,
}) {
  final count = daysShown.clamp(1, 7);
  final start = day.startOfWeek(weekStart);
  return [for (var i = 0; i < count; i++) start.addDays(i)];
}

/// What actually fits in one day's column: the cards to draw, plus how many
/// tasks are hidden behind a "+N" label (0 when nothing overflows).
class DayColumn {
  const new(this.cards, this.hiddenCount);

  final List<Task> cards;
  final int hiddenCount;

  bool get hasOverflow => hiddenCount > 0;
}

/// Splits a day's ordered tasks into a column that is at most [maxRows] rows
/// tall. When there are more tasks than rows, the last row becomes a "+N"
/// label, so only `maxRows - 1` cards are drawn.
DayColumn splitDayColumn(
  List<Task> tasks, {
  int maxRows = WallpaperLayout.maxCardsPerDay,
}) {
  if (tasks.length <= maxRows) {
    return DayColumn(List.unmodifiable(tasks), 0);
  }
  final shown = tasks.take(maxRows - 1).toList();
  return DayColumn(List.unmodifiable(shown), tasks.length - shown.length);
}
