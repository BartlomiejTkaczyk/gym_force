import 'package:intl/intl.dart';

final _liters = NumberFormat('0.##', 'pl');

/// Millilitres as litres, e.g. "2 l", "1,75 l".
String formatLiters(int ml) => '${_liters.format(ml / 1000)} l';

/// A number of glasses with the word in the form the number asks for, e.g.
/// "1 szklanka", "3 szklanki", "8 szklanek".
String formatGlasses(int count) {
  final ones = count % 10;
  final tens = count % 100;
  final word = count == 1
      ? 'szklanka'
      : ones >= 2 && ones <= 4 && (tens < 12 || tens > 14)
      ? 'szklanki'
      : 'szklanek';
  return '$count $word';
}

/// A time of day as on a clock, e.g. 480 minutes from midnight is "08:00".
String formatMinuteOfDay(int minuteOfDay) {
  final hours = '${minuteOfDay ~/ 60}'.padLeft(2, '0');
  final minutes = '${minuteOfDay % 60}'.padLeft(2, '0');
  return '$hours:$minutes';
}
