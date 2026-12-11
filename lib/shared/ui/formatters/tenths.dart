/// Tenths as a decimal number, e.g. 5 → "0,5", 713 → "71,3", 720 → "72".
String formatTenths(int tenths) {
  final whole = tenths ~/ 10;
  final rest = tenths % 10;
  return rest == 0 ? '$whole' : '$whole,$rest';
}

/// The tenths [text] stands for, e.g. "71,3" or "71.3" → 713; null unless
/// it is a number with one decimal place at most.
int? parseTenths(String text) {
  final match = RegExp(r'^(\d{1,6})(?:[.,](\d)?)?$').firstMatch(text.trim());
  if (match == null) return null;
  return int.parse(match[1]!) * 10 + int.parse(match[2] ?? '0');
}
