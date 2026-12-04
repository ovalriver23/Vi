import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/data/app_database.dart';
import 'package:vi/features/tasks/data/task_repository.dart';
import 'package:vi/features/tasks/domain/task.dart';

part 'task_providers.g.dart';

/// The single app database instance, closed when the provider is disposed.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
TaskRepository taskRepository(Ref ref) =>
    TaskRepository(ref.watch(appDatabaseProvider));

/// The day the user is currently looking at. This one value drives everything:
/// the visible week is its Monday, and the task list is this day's tasks.
@riverpod
class SelectedDay extends _$SelectedDay {
  @override
  LocalDate build() => LocalDate.today();

  // A named method reads better than a setter at the call site
  // (`controller.select(day)`), and matches the other navigation methods.
  // ignore: use_setters_to_change_properties
  void select(LocalDate day) => state = day;
  void goToPreviousWeek() => state = state.addDays(-7);
  void goToNextWeek() => state = state.addDays(7);
  void goToToday() => state = LocalDate.today();
}

/// The Monday of the week that contains [SelectedDay].
@riverpod
LocalDate visibleWeekStart(Ref ref) =>
    ref.watch(selectedDayProvider).startOfWeek();

/// All tasks in the visible week, ordered by day and in-day order.
@riverpod
Stream<List<Task>> weekTasks(Ref ref) {
  final repo = ref.watch(taskRepositoryProvider);
  return repo.watchWeek(ref.watch(visibleWeekStartProvider));
}
