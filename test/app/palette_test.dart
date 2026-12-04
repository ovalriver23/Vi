import 'package:flutter_test/flutter_test.dart';
import 'package:vi/app/palette.dart';

void main() {
  group('AppPalette.byIndex', () {
    test('returns the color at a valid index', () {
      expect(AppPalette.byIndex(2), AppPalette.green);
    });

    test('falls back to the first color when out of range', () {
      expect(AppPalette.byIndex(-1), AppPalette.colors.first);
      expect(AppPalette.byIndex(99), AppPalette.colors.first);
    });
  });
}
