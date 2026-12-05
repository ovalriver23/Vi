import 'dart:ui' as ui;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vi/core/calendar_names.dart';
import 'package:vi/features/tasks/presentation/task_providers.dart';
import 'package:vi/features/wallpaper/application/wallpaper_files.dart';
import 'package:vi/features/wallpaper/application/wallpaper_generator.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_layout.dart';
import 'package:vi/features/wallpaper/platform/wallpaper_setter.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_providers.dart';

part 'wallpaper_generator_provider.g.dart';

/// Fallback screen size (iPhone-class) for the rare case the view is not yet
/// attached when a render is requested.
const _fallbackSize = ui.Size(1170, 2532);
const _fallbackPixelRatio = 3.0;

@Riverpod(keepAlive: true)
WallpaperGenerator wallpaperGenerator(Ref ref) {
  final renderer = ref.watch(wallpaperRendererProvider);
  final settingsRepo = ref.watch(wallpaperSettingsRepositoryProvider);
  final taskRepo = ref.watch(taskRepositoryProvider);

  return WallpaperGenerator(
    setter: const IosWallpaperSetter(),
    wallpapersDirectory: wallpapersDirectory,
    renderDay: (day, today) async {
      final settings = await settingsRepo.read();
      final weekStart = day.startOfWeek(settings.weekStart);
      final tasks = await taskRepo.readWeek(weekStart);

      final view = ui.PlatformDispatcher.instance.implicitView;
      final background = await renderer.loadBackground(settings.backgroundPath);
      try {
        return await renderer.renderPng(
          background: background,
          tasks: tasks,
          highlightedDay: day,
          today: today,
          settings: settings,
          pixelSize: view?.physicalSize ?? _fallbackSize,
          pixelRatio: view?.devicePixelRatio ?? _fallbackPixelRatio,
          platform: WallpaperPlatform.ios,
          weekdayLabels: weekdaysShort(
            ui.PlatformDispatcher.instance.locale.languageCode,
          ),
        );
      } finally {
        background?.dispose();
      }
    },
  );
}
