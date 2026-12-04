import 'dart:io';
import 'dart:typed_data';

import 'package:vi/core/local_date.dart';
import 'package:vi/features/wallpaper/platform/wallpaper_setter.dart';

/// Writes the lock-screen images and keeps the folder tidy.
///
/// iOS needs the images pre-rendered because the App Intent only returns a
/// ready file: one image for today and one for each of the next six days, so
/// the day highlighted is correct the morning after without the app running.
/// Files are `<wallpapers>/YYYY-MM-DD.png`; any png that is not one of the
/// current seven days is deleted on every run.
class WallpaperGenerator {
  new({
    required this.renderDay,
    required this.wallpapersDirectory,
    required this.setter,
    this.daysAhead = 7,
  });

  /// Produces the PNG bytes for a day's wallpaper. The second argument is the
  /// real today, so days before it can be dimmed. Injected so tests can run the
  /// file logic without rasterizing anything.
  final Future<Uint8List> Function(LocalDate day, LocalDate today) renderDay;

  /// Resolves (and is expected to create) the folder that holds the images.
  final Future<Directory> Function() wallpapersDirectory;

  final WallpaperSetter setter;
  final int daysAhead;

  /// Renders today plus the next [daysAhead] − 1 days, deletes stale files, and
  /// tells the setter which file is today's.
  Future<void> regenerate(LocalDate today) async {
    final dir = await wallpapersDirectory();
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }

    final keep = <String>{};
    for (var i = 0; i < daysAhead; i++) {
      final day = today.addDays(i);
      final file = File('${dir.path}/${day.toIso()}.png');
      await file.writeAsBytes(await renderDay(day, today), flush: true);
      keep.add(file.path);
    }

    _deleteStale(dir, keep);
    await setter.apply(
      todayImagePath: '${dir.path}/${today.toIso()}.png',
      today: today,
    );
  }

  void _deleteStale(Directory dir, Set<String> keep) {
    for (final entity in dir.listSync()) {
      if (entity is File &&
          entity.path.endsWith('.png') &&
          !keep.contains(entity.path)) {
        entity.deleteSync();
      }
    }
  }
}
