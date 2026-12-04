import 'package:drift/drift.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/data/app_database.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/tasks/domain/task_ordering.dart';

/// The only code that touches drift for tasks. It maps between stored rows
/// (`TaskRow`) and the domain [Task], and keeps the in-day ordering in one
/// place (see [compareTasks]).
class TaskRepository {
  new(this._db);

  final AppDatabase _db;

  /// Streams every task in the Monday–Sunday week starting at [weekStart],
  /// ordered by day and then by the in-day order.
  Stream<List<Task>> watchWeek(LocalDate weekStart) {
    final end = weekStart.addDays(6);
    final query = _db.select(_db.tasks)
      ..where((t) => t.day.isBetweenValues(weekStart.toDbInt, end.toDbInt));
    return query.watch().map(
      (rows) => rows.map(_toDomain).toList()..sort(compareTasks),
    );
  }

  /// Reads the week's tasks once, in day-then-in-day order. Used by the
  /// wallpaper generator, which renders on demand rather than watching.
  Future<List<Task>> readWeek(LocalDate weekStart) async {
    final end = weekStart.addDays(6);
    final rows =
        await (_db.select(_db.tasks)..where(
              (t) => t.day.isBetweenValues(weekStart.toDbInt, end.toDbInt),
            ))
            .get();
    return rows.map(_toDomain).toList()..sort(compareTasks);
  }

  /// Streams one day's tasks in display order.
  Stream<List<Task>> watchDay(LocalDate day) {
    final query = _db.select(_db.tasks)
      ..where((t) => t.day.equals(day.toDbInt));
    return query.watch().map(
      (rows) => rows.map(_toDomain).toList()..sort(compareTasksInDay),
    );
  }

  Future<void> add(Task task) =>
      _db.into(_db.tasks).insert(_toInsertable(task));

  Future<void> update(Task task) => _db.update(_db.tasks).replace(_toRow(task));

  Future<void> delete(String id) =>
      (_db.delete(_db.tasks)..where((t) => t.id.equals(id))).go();

  /// Flips a task's done flag and bumps its [Task.updatedAt]. No-op if the id
  /// is unknown.
  Future<void> toggleDone(String id, {DateTime? now}) async {
    final row = await (_db.select(
      _db.tasks,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return;
    await (_db.update(_db.tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        isDone: Value(!row.isDone),
        updatedAt: Value(now ?? DateTime.now()),
      ),
    );
  }

  /// Rewrites the manual order of untimed tasks: each id gets a
  /// [Task.sortOrder] equal to its position in [orderedIds].
  Future<void> reorder(List<String> orderedIds) {
    return _db.batch((batch) {
      for (var i = 0; i < orderedIds.length; i++) {
        batch.update(
          _db.tasks,
          TasksCompanion(sortOrder: Value(i)),
          where: (t) => t.id.equals(orderedIds[i]),
        );
      }
    });
  }

  Task _toDomain(TaskRow r) => Task(
    id: r.id,
    title: r.title,
    day: LocalDate.fromDbInt(r.day),
    createdAt: r.createdAt,
    updatedAt: r.updatedAt,
    startMinute: r.startMinute,
    endMinute: r.endMinute,
    colorIndex: r.colorIndex,
    isDone: r.isDone,
    sortOrder: r.sortOrder,
  );

  TasksCompanion _toInsertable(Task t) => TasksCompanion.insert(
    id: t.id,
    title: t.title,
    day: t.day.toDbInt,
    createdAt: t.createdAt,
    updatedAt: t.updatedAt,
    startMinute: Value(t.startMinute),
    endMinute: Value(t.endMinute),
    colorIndex: Value(t.colorIndex),
    isDone: Value(t.isDone),
    sortOrder: Value(t.sortOrder),
  );

  TaskRow _toRow(Task t) => TaskRow(
    id: t.id,
    title: t.title,
    day: t.day.toDbInt,
    startMinute: t.startMinute,
    endMinute: t.endMinute,
    colorIndex: t.colorIndex,
    isDone: t.isDone,
    sortOrder: t.sortOrder,
    createdAt: t.createdAt,
    updatedAt: t.updatedAt,
  );
}
