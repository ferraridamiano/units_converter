import 'package:test/test.dart';
import 'package:units_converter/units_converter.dart';

void main() {
  test('zero converts between numeral systems', () {
    for (final from in NUMERAL_SYSTEMS.values) {
      for (final to in NUMERAL_SYSTEMS.values) {
        expect('0'.convertFromTo(from, to), '0', reason: '$from to $to');
      }
    }
  });
}
