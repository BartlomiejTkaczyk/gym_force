import 'package:intl/intl.dart';

final _decimal = NumberFormat('0.##', 'pl');

/// A weight in kilograms without the unit, e.g. "80", "82,5".
String formatWeight(double kg) => _decimal.format(kg);

/// A result of a set without units, e.g. "80 × 10".
String formatResult(double kg, int reps) => '${formatWeight(kg)} × $reps';

/// A day in short, e.g. "23 lis".
String formatShortDate(DateTime date, String locale) =>
    DateFormat('d MMM', locale).format(date);

/// A day with its weekday, e.g. "środa, 25 listopada".
String formatWeekdayDate(DateTime date, String locale) =>
    DateFormat('EEEE, d MMMM', locale).format(date);

/// How long ago [date] was, counted from [today]: "dziś", "wczoraj" or e.g.
/// "3 dni temu".
String formatDaysAgo(DateTime date, DateTime today) {
  final days = DateTime(
    today.year,
    today.month,
    today.day,
  ).difference(DateTime(date.year, date.month, date.day)).inDays;
  return switch (days) {
    0 => 'dziś',
    1 => 'wczoraj',
    _ => '$days dni temu',
  };
}

/// Minutes and seconds, e.g. "1:30", "0:05"; whole seconds, cut down.
String formatClock(Duration duration) {
  final seconds = duration.isNegative ? 0 : duration.inSeconds;
  return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
}
