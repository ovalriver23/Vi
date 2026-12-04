import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/app/app.dart';
import 'package:vi/features/wallpaper/application/wallpaper_regenerator.dart';

void main() {
  runApp(const ProviderScope(child: WallpaperRegenerator(child: ViApp())));
}
