import 'package:flutter/foundation.dart';

/// A calendar date with no time and no time zone: just year, month and day.
///
/// A planner only cares about "Tuesday on this phone", never an instant in
/// time. Using [DateTime] for a task's day invites off-by-one-day bugs around
/// time zones and daylight saving. [LocalDate] sidesteps that: it is stored in
/// the database as a single sortable integer `yyyymmdd` (for example
/// `20261130`) and all arithmetic is done in UTC so a DST shift can never move
/// a date by a day.
@immutable
class LocalDate implements Comparable<LocalDate> {
  const new(this.year, this.month, this.day)
    : assert(month >= 1 && month <= 12, 'month must be 1-12'),
      assert(day >= 1 && day <= 31, 'day must be 1-31');

  /// Today's date on this device, in local time.
  factory today() {
    final now = DateTime.now();
    return LocalDate(now.year, now.month, now.day);
  }

  /// Reads a date back from its `yyyymmdd` database integer.
  factory fromDbInt(int value) {
    final year = value ~/ 10000;
    final month = (value ~/ 100) % 100;
    final day = value % 100;
    return LocalDate(year, month, day);
  }

  final int year;
  final int month;
  final int day;

  /// The `yyyymmdd` integer stored in the database. Sortable and readable.
  int get toDbInt => year * 10000 + month * 100 + day;

  /// Day of the week, 1 = Monday to 7 = Sunday (same as [DateTime.weekday]).
  int get weekday => _utc.weekday;

  /// A new date [amount] days after this one ([amount] may be negative).
  /// Done in UTC and through the [DateTime] constructor so month, year and
  /// leap-year boundaries roll over correctly and DST is never a factor.
  LocalDate addDays(int amount) {
    final shifted = DateTime.utc(year, month, day + amount);
    return LocalDate(shifted.year, shifted.month, shifted.day);
  }

  /// The first day of the week containing this date. [weekStart] is a weekday
  /// in [DateTime] terms (1 = Monday, the default).
  LocalDate startOfWeek([int weekStart = DateTime.monday]) {
    final offset = (weekday - weekStart + 7) % 7;
    return addDays(-offset);
  }

  bool isBefore(LocalDate other) => toDbInt < other.toDbInt;

  bool isAfter(LocalDate other) => toDbInt > other.toDbInt;

  @override
  int compareTo(LocalDate other) => toDbInt.compareTo(other.toDbInt);

  /// `yyyy-mm-dd`, zero-padded. Used for file names and debugging, not for
  /// user-facing display (that goes through the strings/localization layer).
  String toIso() {
    final mm = month.toString().padLeft(2, '0');
    final dd = day.toString().padLeft(2, '0');
    return '$year-$mm-$dd';
  }

  DateTime get _utc => DateTime.utc(year, month, day);

  @override
  bool operator ==(Object other) =>
      other is LocalDate && other.toDbInt == toDbInt;

  @override
  int get hashCode => toDbInt;

  @override
  String toString() => 'LocalDate(${toIso()})';
}
