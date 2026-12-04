import 'package:flutter_test/flutter_test.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_layout.dart';

void main() {
  final t0 = DateTime.utc(2026);
  const monday = LocalDate(2026, 11, 30); // a Monday
  const wednesday = LocalDate(2026, 12, 2);

  Task task(String id) =>
      Task(id: id, title: id, day: monday, createdAt: t0, updatedAt: t0);

  group('topSafeFraction', () {
    test('iOS reserves more room than Android', () {
      expect(
        WallpaperLayout.topSafeFraction(WallpaperPlatform.ios),
        greaterThan(WallpaperLayout.topSafeFraction(WallpaperPlatform.android)),
      );
    });
  });

  group('visibleDaysForWeekOf', () {
    test('7 days is the full Monday–Sunday week', () {
      final days = visibleDaysForWeekOf(wednesday, daysShown: 7);
      expect(days.first, monday);
      expect(days.last, const LocalDate(2026, 12, 6));
      expect(days, hasLength(7));
    });

    test('5 days is Monday–Friday regardless of the reference day', () {
      final days = visibleDaysForWeekOf(wednesday, daysShown: 5);
      expect(days, [
        const LocalDate(2026, 11, 30),
        const LocalDate(2026, 12, 1),
        const LocalDate(2026, 12, 2),
        const LocalDate(2026, 12, 3),
        const LocalDate(2026, 12, 4),
      ]);
    });

    test('clamps out-of-range counts', () {
      expect(visibleDaysForWeekOf(monday, daysShown: 9), hasLength(7));
      expect(visibleDaysForWeekOf(monday, daysShown: 0), hasLength(1));
    });
  });

  group('splitDayColumn', () {
    test('keeps every task when it fits', () {
      final tasks = [task('a'), task('b'), task('c')];
      final column = splitDayColumn(tasks);
      expect(column.cards, hasLength(3));
      expect(column.hasOverflow, isFalse);
      expect(column.hiddenCount, 0);
    });

    test('exactly maxRows tasks does not overflow', () {
      final tasks = [for (var i = 0; i < 5; i++) task('t$i')];
      final column = splitDayColumn(tasks);
      expect(column.cards, hasLength(5));
      expect(column.hasOverflow, isFalse);
    });

    test('collapses the overflow into a +N label', () {
      final tasks = [for (var i = 0; i < 8; i++) task('t$i')];
      final column = splitDayColumn(tasks);
      // 4 cards drawn + a "+4" label fills the 5-row budget.
      expect(column.cards, hasLength(4));
      expect(column.hiddenCount, 4);
      expect(column.hasOverflow, isTrue);
    });
  });
}
