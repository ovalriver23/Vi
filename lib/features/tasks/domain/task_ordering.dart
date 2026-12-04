import 'package:vi/features/tasks/domain/task.dart';

/// Orders two tasks that fall on the **same day**.
///
/// Agreed with the user for open question 2: timed tasks come first, sorted by
/// their start time; untimed tasks follow, in their manual [Task.sortOrder].
/// Remaining ties are broken by [Task.createdAt] then [Task.id] so the result
/// is fully deterministic (important for stable lists and golden tests).
int compareTasksInDay(Task a, Task b) {
  if (a.isTimed != b.isTimed) {
    return a.isTimed ? -1 : 1;
  }
  if (a.isTimed) {
    final byStart = a.startMinute!.compareTo(b.startMinute!);
    if (byStart != 0) return byStart;
  } else {
    final byOrder = a.sortOrder.compareTo(b.sortOrder);
    if (byOrder != 0) return byOrder;
  }
  final byCreated = a.createdAt.compareTo(b.createdAt);
  return byCreated != 0 ? byCreated : a.id.compareTo(b.id);
}

/// Orders tasks that may span several days: earlier days first, then
/// [compareTasksInDay] within each day.
int compareTasks(Task a, Task b) {
  final byDay = a.day.compareTo(b.day);
  return byDay != 0 ? byDay : compareTasksInDay(a, b);
}
