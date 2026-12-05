import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_layout.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings.dart';
import 'package:vi/features/wallpaper/rendering/wallpaper_painter.dart';

/// Rasterizes the [WallpaperPainter] to a PNG off-screen, at any physical size,
/// without the painter ever being mounted in the widget tree. Android needs
/// one image (today); iOS needs seven (today + the next six days), all produced
/// through here so the preview and the exported files always match.
class WallpaperRenderer {
  const new();

  /// Renders a single PNG for [highlightedDay].
  Future<Uint8List> renderPng({
    required ui.Image? background,
    required List<Task> tasks,
    required LocalDate highlightedDay,
    required LocalDate today,
    required WallpaperSettings settings,
    required Size pixelSize,
    required double pixelRatio,
    required WallpaperPlatform platform,
    required List<String> weekdayLabels,
  }) async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);

    WallpaperPainter(
      background: background,
      tasks: tasks,
      highlightedDay: highlightedDay,
      today: today,
      daysShown: settings.daysShown,
      weekStart: settings.weekStart,
      cardOpacity: settings.cardOpacity,
      textBrightness: resolveBrightness(settings.textBrightness),
      platform: platform,
      pixelRatio: pixelRatio,
      weekdayLabels: weekdayLabels,
    ).paint(canvas, pixelSize);

    final picture = recorder.endRecording();
    try {
      final image = await picture.toImage(
        pixelSize.width.round(),
        pixelSize.height.round(),
      );
      try {
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        return data!.buffer.asUint8List();
      } finally {
        image.dispose();
      }
    } finally {
      picture.dispose();
    }
  }

  /// Decodes the stored background copy, or null when none is set.
  Future<ui.Image?> loadBackground(String? path) async {
    if (path == null) return null;
    final bytes = await File(path).readAsBytes();
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    return frame.image;
  }
}

/// Turns the [TextBrightness] choice into a concrete text brightness. `auto`
/// defaults to dark text for now (it reads well on the pastel cards); sampling
/// the background is a later refinement.
Brightness resolveBrightness(TextBrightness choice) => switch (choice) {
  TextBrightness.dark => Brightness.dark,
  TextBrightness.light => Brightness.light,
  TextBrightness.auto => Brightness.dark,
};
