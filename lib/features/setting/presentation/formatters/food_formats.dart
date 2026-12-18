import 'package:intl/intl.dart';

/// Millilitres as litres, e.g. "2 l" or "1,75 l" in Polish.
String formatLiters(int ml, String locale) =>
    '${NumberFormat('0.##', locale).format(ml / 1000)} l';
