/// Helpers for a time of day stored as "minutes since midnight" (0–1439).
///
/// Tasks keep their start and end as a plain minute count instead of a
/// [DateTime] or `TimeOfDay`, so a time has no date or time zone attached and
/// sorts and compares as a simple integer. This is the one place that turns
/// those minutes into "HH:mm" text and back, so the edit sheet and the
/// wallpaper painter format times identically.
abstract final class Minutes {
  /// Midnight, the smallest valid value.
  static const min = 0;

  /// 23:59, the largest valid value.
  static const max = 1439;

  /// True when [value] is a valid minute of the day (0–1439).
  static bool isValid(int value) => value >= min && value <= max;

  /// Formats a minute count as 24-hour "HH:mm" (for example 570 -> "09:30").
  /// Assumes [value] is valid; callers validate user input with [tryParse].
  static String format(int value) {
    final hh = (value ~/ 60).toString().padLeft(2, '0');
    final mm = (value % 60).toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  /// Parses "H:mm" or "HH:mm" into minutes since midnight, or null if the text
  /// is not a valid 24-hour time. Surrounding whitespace is ignored.
  static int? tryParse(String text) {
    final parts = text.trim().split(':');
    if (parts.length != 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return null;
    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) return null;
    return hour * 60 + minute;
  }

  /// Validates a task's optional start/end pair:
  /// - no times set is fine (an untimed task),
  /// - a start alone is fine,
  /// - an end requires a start, and must be strictly after it.
  static bool isValidRange(int? start, int? end) {
    if (end == null) return true;
    if (start == null) return false;
    return end > start;
  }
}
