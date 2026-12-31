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

  test('large numbers do not overflow', () {
    const hex = '10000000000000000';
    const decimal = '18446744073709551616';
    expect(
      hex.convertFromTo(NUMERAL_SYSTEMS.hexadecimal, NUMERAL_SYSTEMS.decimal),
      decimal,
    );
    expect(
      decimal.convertFromTo(
        NUMERAL_SYSTEMS.decimal,
        NUMERAL_SYSTEMS.hexadecimal,
      ),
      hex,
    );
  });
}
