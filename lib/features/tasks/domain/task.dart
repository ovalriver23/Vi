import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vi/core/local_date.dart';

part 'task.freezed.dart';

/// A single planned item. One [Task] belongs to exactly one [day]; it may be
/// untimed, have only a start, or a start and end (validated by the Minutes
/// helper in core).
///
/// [colorIndex] is an index into the app palette rather than a raw color, so
/// the palette can be retuned without migrating stored data. Persistence is
/// drift's job (see the tasks table); this model carries no database concerns.
@freezed
abstract class Task with _$Task {
  const factory({
    required String id,
    required String title,
    required LocalDate day,
    required DateTime createdAt,
    required DateTime updatedAt,
    int? startMinute,
    int? endMinute,
    @Default(0) int colorIndex,
    @Default(false) bool isDone,
    @Default(0) int sortOrder,
  }) = _Task;

  const new _();

  /// A task with a start time is "timed"; it sorts by that time within a day.
  /// Untimed tasks fall back to their manual [sortOrder].
  bool get isTimed => startMinute != null;
}
