import 'package:flutter_test/flutter_test.dart';
import 'package:vi/core/minutes.dart';

void main() {
  group('isValid', () {
    test('accepts the full day range and rejects outside it', () {
      expect(Minutes.isValid(0), isTrue);
      expect(Minutes.isValid(1439), isTrue);
      expect(Minutes.isValid(-1), isFalse);
      expect(Minutes.isValid(1440), isFalse);
    });
  });

  group('format', () {
    test('zero-pads hours and minutes', () {
      expect(Minutes.format(0), '00:00');
      expect(Minutes.format(570), '09:30');
      expect(Minutes.format(1439), '23:59');
    });
  });

  group('tryParse', () {
    test('parses valid times', () {
      expect(Minutes.tryParse('00:00'), 0);
      expect(Minutes.tryParse('09:30'), 570);
      expect(Minutes.tryParse('23:59'), 1439);
    });

    test('accepts a single-digit hour and trims whitespace', () {
      expect(Minutes.tryParse('9:05'), 545);
      expect(Minutes.tryParse('  7:00 '), 420);
    });

    test('rejects malformed or out-of-range text', () {
      expect(Minutes.tryParse('24:00'), isNull);
      expect(Minutes.tryParse('12:60'), isNull);
      expect(Minutes.tryParse('12'), isNull);
      expect(Minutes.tryParse('12:30:00'), isNull);
      expect(Minutes.tryParse('ab:cd'), isNull);
      expect(Minutes.tryParse(''), isNull);
    });

    test('round-trips with format', () {
      for (final m in [0, 1, 545, 570, 720, 1439]) {
        expect(Minutes.tryParse(Minutes.format(m)), m);
      }
    });
  });

  group('isValidRange', () {
    test('no times or start only is valid', () {
      expect(Minutes.isValidRange(null, null), isTrue);
      expect(Minutes.isValidRange(540, null), isTrue);
    });

    test('end requires a start', () {
      expect(Minutes.isValidRange(null, 600), isFalse);
    });

    test('end must be strictly after start', () {
      expect(Minutes.isValidRange(540, 600), isTrue);
      expect(Minutes.isValidRange(600, 600), isFalse);
      expect(Minutes.isValidRange(600, 540), isFalse);
    });
  });
}
