import 'package:flutter_test/flutter_test.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';

void main() {
  final timestamp = DateTime.utc(2026, 11, 30, 8);

  Task sample() => Task(
    id: 'a',
    title: 'Write tests',
    day: const LocalDate(2026, 11, 30),
    createdAt: timestamp,
    updatedAt: timestamp,
  );

  test('applies defaults for optional fields', () {
    final task = sample();
    expect(task.startMinute, isNull);
    expect(task.endMinute, isNull);
    expect(task.colorIndex, 0);
    expect(task.isDone, isFalse);
    expect(task.sortOrder, 0);
  });

  test('isTimed reflects whether a start time is set', () {
    expect(sample().isTimed, isFalse);
    expect(sample().copyWith(startMinute: 540).isTimed, isTrue);
  });

  test('copyWith changes only the given fields and keeps value equality', () {
    final done = sample().copyWith(isDone: true);
    expect(done.isDone, isTrue);
    expect(done.title, 'Write tests');
    expect(done, sample().copyWith(isDone: true));
    expect(done, isNot(sample()));
  });
}
