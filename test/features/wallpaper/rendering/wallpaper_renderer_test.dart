import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/core/calendar_names.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_layout.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings.dart';
import 'package:vi/features/wallpaper/rendering/wallpaper_renderer.dart';

void main() {
  final today = LocalDate.today();
  final t0 = DateTime.utc(2026);

  List<Task> sampleTasks() => [
    Task(
      id: 'a',
      title: 'Standup',
      day: today,
      createdAt: t0,
      updatedAt: t0,
      startMinute: 540,
      endMinute: 570,
    ),
    Task(id: 'b', title: 'Groceries', day: today, createdAt: t0, updatedAt: t0),
  ];

  testWidgets('renders a PNG of the requested physical size', (tester) async {
    await tester.runAsync(() async {
      const renderer = WallpaperRenderer();
      final png = await renderer.renderPng(
        background: null,
        tasks: sampleTasks(),
        highlightedDay: today,
        today: today,
        settings: const WallpaperSettings(),
        pixelSize: const Size(300, 650),
        pixelRatio: 2,
        platform: WallpaperPlatform.ios,
        weekdayLabels: weekdaysShort('en'),
      );

      // Valid, non-trivial PNG.
      expect(png.length, greaterThan(100));
      expect(png.sublist(0, 8), [137, 80, 78, 71, 13, 10, 26, 10]);

      // Decodes back to exactly the requested pixel size.
      final codec = await ui.instantiateImageCodec(png);
      final frame = await codec.getNextFrame();
      expect(frame.image.width, 300);
      expect(frame.image.height, 650);
      frame.image.dispose();
    });
  });

  test('resolveBrightness maps the enum, auto falls back to dark', () {
    expect(resolveBrightness(TextBrightness.dark), Brightness.dark);
    expect(resolveBrightness(TextBrightness.light), Brightness.light);
    expect(resolveBrightness(TextBrightness.auto), Brightness.dark);
  });
}
