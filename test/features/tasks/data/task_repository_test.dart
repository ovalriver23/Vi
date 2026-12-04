import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/data/app_database.dart';
import 'package:vi/features/tasks/data/task_repository.dart';
import 'package:vi/features/tasks/domain/task.dart';

void main() {
  late AppDatabase db;
  late TaskRepository repo;

  final t0 = DateTime.utc(2026, 11, 30, 8);
  const monday = LocalDate(2026, 11, 30);

  Task make(
    String id, {
    LocalDate day = monday,
    int? start,
    int? end,
    int sortOrder = 0,
    bool isDone = false,
    String title = 'Task',
  }) => Task(
    id: id,
    title: title,
    day: day,
    createdAt: t0,
    updatedAt: t0,
    startMinute: start,
    endMinute: end,
    sortOrder: sortOrder,
    isDone: isDone,
  );

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TaskRepository(db);
  });

  tearDown(() => db.close());

  test('add then watchDay returns the stored task', () async {
    await repo.add(make('a', title: 'Buy milk'));
    final tasks = await repo.watchDay(monday).first;
    expect(tasks, hasLength(1));
    expect(tasks.single.id, 'a');
    expect(tasks.single.title, 'Buy milk');
  });

  test('watchDay returns tasks in display order', () async {
    await repo.add(make('errand'));
    await repo.add(make('lunch', start: 720));
    await repo.add(make('meeting', start: 540));
    final ids = (await repo.watchDay(monday).first).map((t) => t.id).toList();
    expect(ids, ['meeting', 'lunch', 'errand']);
  });

  test('watchWeek includes the whole week and excludes other days', () async {
    await repo.add(make('mon'));
    await repo.add(make('sun', day: monday.addDays(6)));
    await repo.add(make('nextMon', day: monday.addDays(7)));
    await repo.add(make('prevSun', day: monday.addDays(-1)));

    final ids = (await repo.watchWeek(monday).first).map((t) => t.id).toList();
    expect(ids, ['mon', 'sun']);
  });

  test('update changes fields', () async {
    await repo.add(make('a', title: 'Old'));
    final stored = (await repo.watchDay(monday).first).single;
    await repo.update(stored.copyWith(title: 'New', colorIndex: 3));
    final updated = (await repo.watchDay(monday).first).single;
    expect(updated.title, 'New');
    expect(updated.colorIndex, 3);
  });

  test('delete removes the task', () async {
    await repo.add(make('a'));
    await repo.delete('a');
    expect(await repo.watchDay(monday).first, isEmpty);
  });

  test('toggleDone flips the flag and bumps updatedAt', () async {
    await repo.add(make('a'));
    final later = t0.add(const Duration(hours: 2));
    await repo.toggleDone('a', now: later);
    final done = (await repo.watchDay(monday).first).single;
    expect(done.isDone, isTrue);
    expect(done.updatedAt.isAtSameMomentAs(later), isTrue);

    await repo.toggleDone('a', now: later);
    expect((await repo.watchDay(monday).first).single.isDone, isFalse);
  });

  test('toggleDone is a no-op for an unknown id', () async {
    await repo.toggleDone('ghost');
    expect(await repo.watchDay(monday).first, isEmpty);
  });

  test('reorder assigns sortOrder by position', () async {
    await repo.add(make('x'));
    await repo.add(make('y', sortOrder: 1));
    await repo.add(make('z', sortOrder: 2));

    await repo.reorder(['z', 'x', 'y']);

    final ids = (await repo.watchDay(monday).first).map((t) => t.id).toList();
    expect(ids, ['z', 'x', 'y']);
  });
}
