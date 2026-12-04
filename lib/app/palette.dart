import 'package:material_ui/material_ui.dart';

/// Soft task colors. Tasks store an index into [colors] instead of a raw
/// color, so the palette can be retuned or themed without a data migration.
abstract final class AppPalette {
  static const blue = Color(0xFF8DB8E8);
  static const yellow = Color(0xFFF2D675);
  static const green = Color(0xFF9CCFA4);
  static const peach = Color(0xFFF4B69A);
  static const lavender = Color(0xFFBBA8E0);
  static const grey = Color(0xFFB8BCC4);

  /// Order matters: it is persisted through `Task.colorIndex`. Only append.
  static const colors = <Color>[blue, yellow, green, peach, lavender, grey];

  /// Out-of-range indexes (for example from a future palette that was
  /// shortened) fall back to the first color instead of crashing.
  static Color byIndex(int index) =>
      index >= 0 && index < colors.length ? colors[index] : colors.first;
}
