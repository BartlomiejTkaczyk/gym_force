import 'package:intl/intl.dart';

/// A number with up to two decimal places, as [locale] writes it, e.g. "2",
/// and "1,25" in Polish or "1.25" in English.
String formatDecimal(num value, String locale) =>
    NumberFormat('0.##', locale).format(value);

/// A whole number, grouped as [locale] has it from 10 000 up, e.g. "2200",
/// and "12 500" in Polish or "12,500" in English.
String formatWhole(num value, String locale) => value.abs() < 10000
    ? '${value.round()}'
    : NumberFormat.decimalPattern(locale).format(value);

/// Millilitres as litres without the unit, e.g. 1250 → "1,25" in Polish.
String formatLitersAmount(int ml, String locale) =>
    formatDecimal(ml / 1000, locale);
