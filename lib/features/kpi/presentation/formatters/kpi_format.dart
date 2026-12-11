import 'package:health_force_mockup/features/kpi/domain/enums/body_part.dart';
import 'package:health_force_mockup/features/kpi/domain/enums/measurement_kind.dart';
import 'package:intl/intl.dart';

final _decimal = NumberFormat('0.##', 'pl');

/// Grams as kilograms without the unit, e.g. 71300 → "71,3".
String formatKg(int grams) => _decimal.format(grams / 1000);

/// Millimetres as centimetres without the unit, e.g. 874 → "87,4".
String formatCm(int mm) => _decimal.format(mm / 10);

/// A number of kilograms or centimetres without the unit, e.g. 71.3 →
/// "71,3".
String formatDecimal(num value) => _decimal.format(value);

/// A change with its sign, e.g. "+0,4", "−1,2", "±0".
String formatSigned(num value) {
  final rounded = (value * 10).round() / 10;
  final sign = rounded > 0
      ? '+'
      : rounded < 0
      ? '−'
      : '±';
  return '$sign${_decimal.format(rounded.abs())}';
}

/// A day in short, e.g. "20 lis".
String formatShortDate(DateTime date, String locale) =>
    DateFormat('d MMM', locale).format(date);

/// A day as on a chart's axis, e.g. "16.11".
String formatAxisDate(DateTime date) =>
    '${date.day}.${date.month.toString().padLeft(2, '0')}';

/// The name of a measurement on the list of the next ones.
String measurementKindLabel(MeasurementKind kind) => switch (kind) {
  MeasurementKind.weight => 'Waga',
  MeasurementKind.waist => 'Obwód w pasie',
  MeasurementKind.circumferences => 'Ramię, klatka, udo',
  MeasurementKind.photos => 'Zdjęcia',
  MeasurementKind.summary => 'Podsumowanie',
};

/// The name of a body part, e.g. "Pas".
String bodyPartLabel(BodyPart part) => switch (part) {
  BodyPart.waist => 'Pas',
  BodyPart.arm => 'Ramię',
  BodyPart.chest => 'Klatka',
  BodyPart.thigh => 'Udo',
};
