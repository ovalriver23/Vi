import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:vi/core/local_date.dart';

/// The folder that holds the generated lock-screen images.
Future<Directory> wallpapersDirectory() async {
  final docs = await getApplicationDocumentsDirectory();
  return Directory('${docs.path}/wallpapers');
}

/// The file the lock screen should show today, whether or not it exists yet.
Future<File> todayWallpaperFile() async {
  final dir = await wallpapersDirectory();
  return File('${dir.path}/${LocalDate.today().toIso()}.png');
}

/// Whether today's image has been generated — used by the setup "Test it".
Future<bool> todayWallpaperExists() async {
  final file = await todayWallpaperFile();
  return file.existsSync();
}
