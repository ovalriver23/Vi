import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/tasks/presentation/task_providers.dart';
import 'package:vi/features/wallpaper/application/wallpaper_files.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings_repository.dart';
import 'package:vi/features/wallpaper/platform/background_image_store.dart';
import 'package:vi/features/wallpaper/rendering/wallpaper_renderer.dart';

part 'wallpaper_providers.g.dart';

@Riverpod(keepAlive: true)
WallpaperSettingsRepository wallpaperSettingsRepository(Ref ref) =>
    WallpaperSettingsRepository(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
WallpaperRenderer wallpaperRenderer(Ref ref) => const WallpaperRenderer();

@Riverpod(keepAlive: true)
BackgroundImageStore backgroundImageStore(Ref ref) => BackgroundImageStore();

/// The live wallpaper settings (defaults until the user saves anything). Kept
/// alive because the generator (and preview/settings) watch it continuously.
@Riverpod(keepAlive: true)
Stream<WallpaperSettings> wallpaperSettings(Ref ref) =>
    ref.watch(wallpaperSettingsRepositoryProvider).watch();

@riverpod
WallpaperSettingsActions wallpaperSettingsActions(Ref ref) =>
    WallpaperSettingsActions(
      ref.watch(wallpaperSettingsRepositoryProvider),
      ref.watch(backgroundImageStoreProvider),
    );

/// Tasks of the current real-world week, used by the preview and (later) the
/// generator. Independent of the plan screen's selected day. Kept alive so the
/// generator can watch it without the stream churning on navigation.
@Riverpod(keepAlive: true)
Stream<List<Task>> currentWeekTasks(Ref ref) {
  final settings = ref.watch(wallpaperSettingsProvider).asData?.value;
  final weekStart = settings?.weekStart ?? DateTime.monday;
  final start = LocalDate.today().startOfWeek(weekStart);
  return ref.watch(taskRepositoryProvider).watchWeek(start);
}

/// The decoded background image for the current settings, or null if none is
/// set or it fails to load.
@riverpod
Future<ui.Image?> backgroundImage(Ref ref) async {
  final settings = ref.watch(wallpaperSettingsProvider).asData?.value;
  return await ref
      .watch(wallpaperRendererProvider)
      .loadBackground(settings?.backgroundPath);
}

/// Whether today's lock-screen image has been generated yet. The setup screen
/// watches this and refreshes it when the user taps "Test it".
@riverpod
Future<bool> todayWallpaperReady(Ref ref) => todayWallpaperExists();

/// Mediates wallpaper settings changes. Each setter reads the current row,
/// applies one change, and writes it back so partial updates are safe.
class WallpaperSettingsActions {
  new(this._repo, this._backgrounds);

  final WallpaperSettingsRepository _repo;
  final BackgroundImageStore _backgrounds;

  Future<void> setDaysShown(int days) =>
      _update((s) => s.copyWith(daysShown: days));

  Future<void> setTextBrightness(TextBrightness brightness) =>
      _update((s) => s.copyWith(textBrightness: brightness));

  Future<void> setCardOpacity(double opacity) =>
      _update((s) => s.copyWith(cardOpacity: opacity));

  Future<void> completeOnboarding() =>
      _update((s) => s.copyWith(onboardingDone: true));

  /// Picks a new background and saves its path. No-op if the user cancels.
  Future<void> changeBackground(Size pixelSize) async {
    final path = await _backgrounds.pickAndSave(pixelSize: pixelSize);
    if (path == null) return;
    await _update((s) => s.copyWith(backgroundPath: path));
  }

  Future<void> _update(
    WallpaperSettings Function(WallpaperSettings) change,
  ) async {
    final current = await _repo.read();
    await _repo.save(change(current));
  }
}
