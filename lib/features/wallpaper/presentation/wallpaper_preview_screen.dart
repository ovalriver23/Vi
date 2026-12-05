import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/core/calendar_names.dart';
import 'package:vi/core/l10n.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_layout.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_providers.dart';
import 'package:vi/features/wallpaper/rendering/screen_metrics.dart';
import 'package:vi/features/wallpaper/rendering/wallpaper_painter.dart';
import 'package:vi/features/wallpaper/rendering/wallpaper_renderer.dart';

/// Shows the lock screen exactly as it will be exported: the same
/// [WallpaperPainter] is drawn at the device's physical size and scaled down to
/// fit, so what you see here is what lands on the lock screen.
class WallpaperPreviewScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(wallpaperSettingsProvider);
    final tasks = ref.watch(currentWeekTasksProvider).asData?.value ?? const [];
    final background = ref.watch(backgroundImageProvider).asData?.value;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.previewTitle)),
      body: settingsAsync.when(
        data: (settings) =>
            _Preview(settings: settings, tasks: tasks, background: background),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('$error')),
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const new({
    required this.settings,
    required this.tasks,
    required this.background,
  });

  final WallpaperSettings settings;
  final List<Task> tasks;
  final ui.Image? background;

  @override
  Widget build(BuildContext context) {
    final metrics = ScreenMetrics.of(context);
    final today = LocalDate.today();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: FittedBox(
            child: SizedBox(
              width: metrics.physicalSize.width,
              height: metrics.physicalSize.height,
              child: CustomPaint(
                size: metrics.physicalSize,
                painter: WallpaperPainter(
                  background: background,
                  tasks: tasks,
                  highlightedDay: today,
                  today: today,
                  daysShown: settings.daysShown,
                  weekStart: settings.weekStart,
                  cardOpacity: settings.cardOpacity,
                  textBrightness: resolveBrightness(settings.textBrightness),
                  platform: WallpaperPlatform.ios,
                  pixelRatio: metrics.pixelRatio,
                  weekdayLabels: weekdaysShort(
                    Localizations.localeOf(context).languageCode,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
