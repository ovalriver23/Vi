import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/data/task_repository.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/tasks/presentation/task_providers.dart';

part 'task_actions.g.dart';

@riverpod
TaskActions taskActions(Ref ref) =>
    TaskActions(ref.watch(taskRepositoryProvider));

/// Mediates task mutations between the UI and the repository: generates ids,
/// stamps timestamps, and trims input so widgets never do any of that.
class TaskActions {
  new(this._repo);

  final TaskRepository _repo;
  static const _uuid = Uuid();

  Future<void> create({
    required String title,
    required LocalDate day,
    int? startMinute,
    int? endMinute,
    int colorIndex = 0,
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now();
    return _repo.add(
      Task(
        id: _uuid.v4(),
        title: title.trim(),
        day: day,
        createdAt: timestamp,
        updatedAt: timestamp,
        startMinute: startMinute,
        endMinute: endMinute,
        colorIndex: colorIndex,
      ),
    );
  }

  Future<void> save(Task task, {DateTime? now}) =>
      _repo.update(task.copyWith(updatedAt: now ?? DateTime.now()));

  /// Re-inserts a task as-is (keeping its id), used to undo a swipe delete.
  Future<void> restore(Task task) => _repo.add(task);

  Future<void> delete(String id) => _repo.delete(id);

  Future<void> toggleDone(String id) => _repo.toggleDone(id);
}
