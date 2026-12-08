import 'package:intl/intl.dart';

final _decimal = NumberFormat('0.##', 'pl');
final _whole = NumberFormat.decimalPattern('pl');

/// A number with up to two decimal places, e.g. "1,25", "2".
String formatDecimal(num value) => _decimal.format(value);

/// A whole number, with spaces between thousands from 10 000 up, e.g.
/// "2200", "12 500".
String formatWhole(num value) =>
    value.abs() < 10000 ? '${value.round()}' : _whole.format(value);

/// Millilitres as litres without the unit, e.g. 1250 → "1,25".
String formatLitersAmount(int ml) => formatDecimal(ml / 1000);
