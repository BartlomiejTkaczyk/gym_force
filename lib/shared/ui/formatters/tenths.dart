import 'package:intl/intl.dart';

/// Tenths as a decimal number in [locale], e.g. 5 → "0,5", 713 → "71,3",
/// 720 → "72" in Polish; 713 → "71.3" in English.
String formatTenths(int tenths, String locale) {
  final whole = tenths ~/ 10;
  final rest = tenths % 10;
  if (rest == 0) return '$whole';
  final separator = NumberFormat.decimalPattern(locale).symbols.DECIMAL_SEP;
  return '$whole$separator$rest';
}

/// The tenths [text] stands for, e.g. "71,3" or "71.3" → 713; null unless
/// it is a number with one decimal place at most. Takes either separator,
/// whatever the language.
int? parseTenths(String text) {
  final match = RegExp(r'^(\d{1,6})(?:[.,](\d)?)?$').firstMatch(text.trim());
  if (match == null) return null;
  return int.parse(match[1]!) * 10 + int.parse(match[2] ?? '0');
}
