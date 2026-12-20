import 'package:intl/intl.dart';

/// Up to two decimal places, using the locale's decimal separator.
String formatDecimal(num value, String locale) =>
    NumberFormat('0.##', locale).format(value);

/// A whole number, using grouping for values of 10 000 and above.
String formatWhole(num value, String locale) =>
    (value.abs() < 10000
            ? NumberFormat('0', locale)
            : NumberFormat.decimalPattern(locale))
        .format(value.round());
