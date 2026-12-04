import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/wallpaper/application/wallpaper_generator.dart';
import 'package:vi/features/wallpaper/platform/wallpaper_setter.dart';

class _RecordingSetter implements WallpaperSetter {
  String? appliedPath;
  LocalDate? appliedDay;

  @override
  Future<void> apply({
    required String todayImagePath,
    required LocalDate today,
  }) async {
    appliedPath = todayImagePath;
    appliedDay = today;
  }
}

void main() {
  late Directory dir;
  late _RecordingSetter setter;
  late int renderCalls;

  const today = LocalDate(2026, 12, 4);

  WallpaperGenerator build() => WallpaperGenerator(
    renderDay: (day, today) async {
      renderCalls++;
      return Uint8List.fromList([1, 2, 3]);
    },
    wallpapersDirectory: () async => dir,
    setter: setter,
  );

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('vi_wallpapers');
    setter = _RecordingSetter();
    renderCalls = 0;
  });

  tearDown(() => dir.delete(recursive: true));

  List<String> pngNames() =>
      dir
          .listSync()
          .whereType<File>()
          .map((f) => f.uri.pathSegments.last)
          .toList()
        ..sort();

  test('writes one image per day for today plus the next six', () async {
    await build().regenerate(today);

    expect(renderCalls, 7);
    expect(pngNames(), [
      '2026-12-04.png',
      '2026-12-05.png',
      '2026-12-06.png',
      '2026-12-07.png',
      '2026-12-08.png',
      '2026-12-09.png',
      '2026-12-10.png',
    ]);
  });

  test('tells the setter which file is today', () async {
    await build().regenerate(today);
    expect(setter.appliedPath, '${dir.path}/2026-12-04.png');
    expect(setter.appliedDay, today);
  });

  test('deletes stale images from previous runs', () async {
    File('${dir.path}/2026-12-01.png').writeAsBytesSync([9]);
    File('${dir.path}/2026-11-30.png').writeAsBytesSync([9]);

    await build().regenerate(today);

    expect(pngNames().contains('2026-12-01.png'), isFalse);
    expect(pngNames().contains('2026-11-30.png'), isFalse);
    expect(pngNames(), hasLength(7));
  });

  test('creates the folder if it does not exist yet', () async {
    final nested = Directory('${dir.path}/wallpapers');
    final generator = WallpaperGenerator(
      renderDay: (_, _) async => Uint8List.fromList([1]),
      wallpapersDirectory: () async => nested,
      setter: setter,
    );

    await generator.regenerate(today);
    expect(nested.existsSync(), isTrue);
    expect(nested.listSync().whereType<File>(), hasLength(7));
  });
}
