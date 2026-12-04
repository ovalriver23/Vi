import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

/// Supplies the bytes of a photo the user picked. Abstracted so tests can feed
/// bytes directly without going through the gallery.
abstract interface class PhotoSource {
  Future<Uint8List?> pickImageBytes();
}

/// The real source: the device photo gallery via image_picker.
class GalleryPhotoSource implements PhotoSource {
  new([ImagePicker? picker]) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  @override
  Future<Uint8List?> pickImageBytes() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 100,
    );
    if (file == null) return null;
    return await file.readAsBytes();
  }
}

/// Picks a photo once, crops it to the screen aspect ratio ("cover") at the
/// screen's physical resolution, and saves a private copy in app documents.
/// The returned path is stored in `WallpaperSettings.backgroundPath`.
class BackgroundImageStore {
  new({PhotoSource? source, Future<Directory> Function()? directory})
    : _source = source ?? GalleryPhotoSource(),
      _directory = directory ?? getApplicationDocumentsDirectory;

  final PhotoSource _source;
  final Future<Directory> Function() _directory;

  static const fileName = 'background.png';

  /// Returns the saved path, or null if the user cancelled the picker.
  Future<String?> pickAndSave({required Size pixelSize}) async {
    final bytes = await _source.pickImageBytes();
    if (bytes == null) return null;
    final cropped = await coverCropToPng(bytes, pixelSize);
    final dir = await _directory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(cropped, flush: true);
    return file.path;
  }
}

/// Decodes [bytes], scales and center-crops to cover [pixelSize] exactly, and
/// re-encodes as a PNG at that size. The same `BoxFit.cover` the painter uses,
/// so the saved copy already matches the screen and never needs cropping again.
Future<Uint8List> coverCropToPng(Uint8List bytes, Size pixelSize) async {
  final codec = await ui.instantiateImageCodec(bytes);
  final frame = await codec.getNextFrame();
  final source = frame.image;
  try {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    paintImage(
      canvas: canvas,
      rect: Offset.zero & pixelSize,
      image: source,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
    );
    final picture = recorder.endRecording();
    try {
      final out = await picture.toImage(
        pixelSize.width.round(),
        pixelSize.height.round(),
      );
      try {
        final data = await out.toByteData(format: ui.ImageByteFormat.png);
        return data!.buffer.asUint8List();
      } finally {
        out.dispose();
      }
    } finally {
      picture.dispose();
    }
  } finally {
    source.dispose();
  }
}
