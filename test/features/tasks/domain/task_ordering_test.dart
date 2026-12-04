import 'package:flutter_test/flutter_test.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/tasks/domain/task_ordering.dart';

void main() {
  final t0 = DateTime.utc(2026, 11, 30, 8);
  const day = LocalDate(2026, 11, 30);

  Task make(
    String id, {
    int? start,
    int sortOrder = 0,
    DateTime? createdAt,
    LocalDate on = day,
  }) => Task(
    id: id,
    title: id,
    day: on,
    createdAt: createdAt ?? t0,
    updatedAt: createdAt ?? t0,
    startMinute: start,
    sortOrder: sortOrder,
  );

  List<String> idsSorted(List<Task> tasks, int Function(Task, Task) by) =>
      (tasks.toList()..sort(by)).map((t) => t.id).toList();

  group('compareTasksInDay', () {
    test('timed tasks come before untimed ones', () {
      final timed = make('timed', start: 600);
      final untimed = make('untimed');
      expect(compareTasksInDay(timed, untimed), lessThan(0));
      expect(compareTasksInDay(untimed, timed), greaterThan(0));
    });

    test('timed tasks sort by start time', () {
      final tasks = [
        make('noon', start: 720),
        make('nine', start: 540),
        make('three', start: 900),
      ];
      expect(idsSorted(tasks, compareTasksInDay), ['nine', 'noon', 'three']);
    });

    test('untimed tasks sort by manual sortOrder', () {
      final tasks = [
        make('c', sortOrder: 2),
        make('a'),
        make('b', sortOrder: 1),
      ];
      expect(idsSorted(tasks, compareTasksInDay), ['a', 'b', 'c']);
    });

    test('equal keys fall back to createdAt then id for a stable order', () {
      final earlier = make('z', start: 540, createdAt: t0);
      final later = make(
        'a',
        start: 540,
        createdAt: t0.add(const Duration(hours: 1)),
      );
      expect(compareTasksInDay(earlier, later), lessThan(0));

      final sameTime = [
        make('b', start: 540, createdAt: t0),
        make('a', start: 540, createdAt: t0),
      ];
      expect(idsSorted(sameTime, compareTasksInDay), ['a', 'b']);
    });

    test('a full day orders timed-by-time then untimed-by-order', () {
      final tasks = [
        make('errand2', sortOrder: 1),
        make('meeting', start: 540),
        make('errand1'),
        make('lunch', start: 720),
      ];
      expect(idsSorted(tasks, compareTasksInDay), [
        'meeting',
        'lunch',
        'errand1',
        'errand2',
      ]);
    });
  });

  group('compareTasks', () {
    test('orders by day first, then in-day order', () {
      final tasks = [
        make('tue-late', start: 900, on: const LocalDate(2026, 12, 1)),
        make('mon-untimed'),
        make('tue-early', start: 540, on: const LocalDate(2026, 12, 1)),
        make('mon-timed', start: 600),
      ];
      expect(idsSorted(tasks, compareTasks), [
        'mon-timed',
        'mon-untimed',
        'tue-early',
        'tue-late',
      ]);
    });
  });
}
