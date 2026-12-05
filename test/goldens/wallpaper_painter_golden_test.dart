@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/core/calendar_names.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_layout.dart';
import 'package:vi/features/wallpaper/rendering/wallpaper_painter.dart';

/// Golden tests render the painter against committed reference PNGs. They are
/// tagged `golden` and excluded on CI, where platform rendering differences
/// would cause false failures; run them locally with
/// `flutter test --update-goldens` after an intended visual change.
void main() {
  const monday = LocalDate(2026, 11, 30);
  const wednesday = LocalDate(2026, 12, 2); // today / highlighted
  final created = DateTime.utc(2026);

  Task task(
    String title,
    LocalDate day, {
    int? start,
    int? end,
    bool done = false,
    int color = 0,
    int order = 0,
  }) => Task(
    id: '$title-${day.toDbInt}',
    title: title,
    day: day,
    createdAt: created,
    updatedAt: created,
    startMinute: start,
    endMinute: end,
    isDone: done,
    colorIndex: color,
    sortOrder: order,
  );

  // A full week: past days (dimmed), today (highlighted, overflowing), later
  // days, completed tasks, timed and untimed tasks.
  final tasks = <Task>[
    task('Gym', monday, start: 420, end: 480, color: 2),
    task('Report', monday, done: true, color: 3),
    task('Dentist', const LocalDate(2026, 12, 1), start: 840, color: 4),
    for (final (i, title) in [
      'Standup',
      'Review',
      'Lunch',
      'Call Ann',
      'Groceries',
      'Pay rent',
      'Walk',
    ].indexed)
      task(
        title,
        wednesday,
        start: i < 3 ? 540 + i * 90 : null,
        done: i == 1,
        color: i % 6,
        order: i,
      ),
    task('Design', const LocalDate(2026, 12, 3), start: 660, done: true),
    task('Trip', const LocalDate(2026, 12, 4), color: 5),
  ];

  WallpaperPainter painter({required int daysShown}) => WallpaperPainter(
    background: null,
    tasks: tasks,
    highlightedDay: wednesday,
    today: wednesday,
    daysShown: daysShown,
    weekStart: DateTime.monday,
    cardOpacity: 0.75,
    textBrightness: Brightness.light,
    platform: WallpaperPlatform.ios,
    pixelRatio: 2,
    weekdayLabels: weekdaysShort('en'),
  );

  Future<void> expectGolden(
    WidgetTester tester, {
    required Size size,
    required int daysShown,
    required String name,
  }) async {
    await tester.pumpWidget(
      Center(
        child: RepaintBoundary(
          child: CustomPaint(
            size: size,
            painter: painter(daysShown: daysShown),
            child: SizedBox.fromSize(size: size),
          ),
        ),
      ),
    );
    await expectLater(
      find.byType(RepaintBoundary),
      matchesGoldenFile('$name.png'),
    );
  }

  testWidgets('small phone, 7 days', (tester) async {
    await expectGolden(
      tester,
      size: const Size(320, 690),
      daysShown: 7,
      name: 'wallpaper_small_7',
    );
  });

  testWidgets('large phone, 7 days', (tester) async {
    await expectGolden(
      tester,
      size: const Size(450, 950),
      daysShown: 7,
      name: 'wallpaper_large_7',
    );
  });

  testWidgets('small phone, 5 days', (tester) async {
    await expectGolden(
      tester,
      size: const Size(320, 690),
      daysShown: 5,
      name: 'wallpaper_small_5',
    );
  });
}
