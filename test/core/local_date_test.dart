import 'package:flutter_test/flutter_test.dart';
import 'package:vi/core/local_date.dart';

void main() {
  group('LocalDate db encoding', () {
    test('toDbInt packs the date as yyyymmdd', () {
      expect(const LocalDate(2026, 11, 30).toDbInt, 20261130);
      expect(const LocalDate(2026, 1, 5).toDbInt, 20260105);
    });

    test('fromDbInt is the inverse of toDbInt', () {
      for (final date in [
        const LocalDate(2026, 11, 30),
        const LocalDate(2024, 2, 29),
        const LocalDate(2000, 1, 1),
      ]) {
        expect(LocalDate.fromDbInt(date.toDbInt), date);
      }
    });
  });

  group('weekday', () {
    test('1 = Monday to 7 = Sunday', () {
      // 2024-01-01 was a Monday.
      expect(const LocalDate(2024, 1, 1).weekday, DateTime.monday);
      expect(const LocalDate(2024, 1, 7).weekday, DateTime.sunday);
    });
  });

  group('addDays', () {
    test('adds within a month', () {
      expect(
        const LocalDate(2026, 11, 10).addDays(5),
        const LocalDate(2026, 11, 15),
      );
    });

    test('rolls over a month boundary', () {
      expect(
        const LocalDate(2026, 11, 30).addDays(1),
        const LocalDate(2026, 12, 1),
      );
    });

    test('rolls over a year boundary', () {
      expect(
        const LocalDate(2026, 12, 31).addDays(1),
        const LocalDate(2027, 1, 1),
      );
      expect(
        const LocalDate(2026, 1, 1).addDays(-1),
        const LocalDate(2025, 12, 31),
      );
    });

    test('handles leap-year end of February', () {
      // 2024 is a leap year, 2026 is not.
      expect(
        const LocalDate(2024, 2, 28).addDays(1),
        const LocalDate(2024, 2, 29),
      );
      expect(
        const LocalDate(2024, 2, 29).addDays(1),
        const LocalDate(2024, 3, 1),
      );
      expect(
        const LocalDate(2026, 2, 28).addDays(1),
        const LocalDate(2026, 3, 1),
      );
    });

    test('negative amounts go backwards', () {
      expect(
        const LocalDate(2026, 3, 1).addDays(-1),
        const LocalDate(2026, 2, 28),
      );
    });
  });

  group('startOfWeek', () {
    test('Monday start returns the Monday of that week', () {
      // 2024-01-03 is a Wednesday.
      expect(
        const LocalDate(2024, 1, 3).startOfWeek(),
        const LocalDate(2024, 1, 1),
      );
    });

    test('a date that is already the week start is unchanged', () {
      expect(
        const LocalDate(2024, 1, 1).startOfWeek(),
        const LocalDate(2024, 1, 1),
      );
    });

    test('respects a Sunday week start', () {
      expect(
        const LocalDate(2024, 1, 3).startOfWeek(DateTime.sunday),
        const LocalDate(2023, 12, 31),
      );
    });
  });

  group('comparison', () {
    test('isBefore / isAfter', () {
      const a = LocalDate(2026, 11, 29);
      const b = LocalDate(2026, 11, 30);
      expect(a.isBefore(b), isTrue);
      expect(b.isAfter(a), isTrue);
      expect(a.isAfter(b), isFalse);
    });

    test('equal dates are equal and share a hashCode', () {
      const a = LocalDate(2026, 11, 30);
      const b = LocalDate(2026, 11, 30);
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('sorts chronologically via compareTo', () {
      final dates = [
        const LocalDate(2026, 12, 1),
        const LocalDate(2025, 1, 1),
        const LocalDate(2026, 11, 30),
      ]..sort();
      expect(dates, [
        const LocalDate(2025, 1, 1),
        const LocalDate(2026, 11, 30),
        const LocalDate(2026, 12, 1),
      ]);
    });
  });

  group('formatting', () {
    test('toIso zero-pads month and day', () {
      expect(const LocalDate(2026, 1, 5).toIso(), '2026-01-05');
      expect(const LocalDate(2026, 11, 30).toIso(), '2026-11-30');
    });
  });

  group('today', () {
    test('matches the local calendar date', () {
      final now = DateTime.now();
      final today = LocalDate.today();
      expect(today.year, now.year);
      expect(today.month, now.month);
      expect(today.day, now.day);
    });
  });
}
