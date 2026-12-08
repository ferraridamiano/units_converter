import 'package:units_converter/models/conversion_node.dart';
import 'package:units_converter/models/double_property.dart';
import 'package:units_converter/models/property.dart';
import 'package:units_converter/models/unit.dart';

// Available ANGLE units
enum ANGLE {
  degree,
  minutes,
  seconds,
  radians,
  mils,
  grads,
}

class Angle extends DoubleProperty<ANGLE> {
  ///Class for angle conversions, e.g. if you want to convert 1 radiant in degree:
  ///```dart
  ///var angle = Angle(removeTrailingZeros: false);
  ///angle.convert(ANGLE.radians, 1);
  ///print(ANGLE.degree);
  /// ```
  Angle(
      {super.significantFigures,
      super.removeTrailingZeros,
      super.useScientificNotation,
      super.decimalSeparator,
      name})
      : super(
          name: name ?? PROPERTY.angle,
          mapSymbols: {
            ANGLE.degree: '°',
            ANGLE.minutes: "'",
            ANGLE.seconds: "''",
            ANGLE.radians: 'rad',
            ANGLE.mils: 'mil',
            ANGLE.grads: 'grad',
          },
          conversionTree: ConversionNode(name: ANGLE.degree, children: [
            ConversionNode(
              coefficientProduct: 1 / 60,
              name: ANGLE.minutes,
            ),
            ConversionNode(
              coefficientProduct: 1 / 3600,
              name: ANGLE.seconds,
            ),
            ConversionNode(
              coefficientProduct: 57.295779513,
              name: ANGLE.radians,
            ),
            ConversionNode(
              coefficientProduct: 0.05625,
              name: ANGLE.mils,
            ),
            ConversionNode(
              coefficientProduct: 0.9,
              name: ANGLE.grads,
            ),
          ]),
        );

  Unit get degree => getUnit(ANGLE.degree);
  Unit get minutes => getUnit(ANGLE.minutes);
  Unit get seconds => getUnit(ANGLE.seconds);
  Unit get radians => getUnit(ANGLE.radians);
  Unit get mils => getUnit(ANGLE.mils);
  Unit get grads => getUnit(ANGLE.grads);
}
