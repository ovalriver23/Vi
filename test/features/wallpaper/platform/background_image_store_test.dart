import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/features/wallpaper/platform/background_image_store.dart';

class _FakeSource implements PhotoSource {
  new(this.bytes);

  final Uint8List? bytes;

  @override
  Future<Uint8List?> pickImageBytes() async => bytes;
}

Future<Uint8List> _solidPng(int width, int height) async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(
    Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
    Paint()..color = const Color(0xFF3366CC),
  );
  final picture = recorder.endRecording();
  final image = await picture.toImage(width, height);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}

Future<ui.Image> _decode(Uint8List bytes) async {
  final codec = await ui.instantiateImageCodec(bytes);
  return (await codec.getNextFrame()).image;
}

void main() {
  testWidgets('coverCropToPng outputs exactly the target size', (tester) async {
    await tester.runAsync(() async {
      final source = await _solidPng(100, 60);
      final cropped = await coverCropToPng(source, const Size(40, 80));
      final image = await _decode(cropped);
      expect(image.width, 40);
      expect(image.height, 80);
    });
  });

  testWidgets('pickAndSave writes the cropped copy and returns its path', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final dir = await Directory.systemTemp.createTemp('vi_bg_test');
      addTearDown(() => dir.delete(recursive: true));

      final store = BackgroundImageStore(
        source: _FakeSource(await _solidPng(200, 100)),
        directory: () async => dir,
      );

      final path = await store.pickAndSave(pixelSize: const Size(50, 90));
      expect(path, isNotNull);
      expect(File(path!).existsSync(), isTrue);

      final image = await _decode(await File(path).readAsBytes());
      expect(image.width, 50);
      expect(image.height, 90);
    });
  });

  testWidgets('pickAndSave returns null when the user cancels', (tester) async {
    await tester.runAsync(() async {
      final store = BackgroundImageStore(
        source: _FakeSource(null),
        directory: () async => Directory.systemTemp,
      );
      expect(await store.pickAndSave(pixelSize: const Size(10, 10)), isNull);
    });
  });
}
