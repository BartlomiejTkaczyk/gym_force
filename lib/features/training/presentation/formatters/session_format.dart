import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:intl/intl.dart';

/// A weight in kilograms without the unit, e.g. "80", "82,5".
String formatWeight(double kg, String locale) => formatDecimal(kg, locale);

/// A result of a set without units, e.g. "80 × 10".
String formatResult(double kg, int reps, String locale) =>
    '${formatWeight(kg, locale)} × $reps';

/// A day in short, e.g. "23 lis".
String formatShortDate(DateTime date, String locale) =>
    DateFormat.MMMd(locale).format(date);

/// A day with its weekday, e.g. "środa, 25 listopada".
String formatWeekdayDate(DateTime date, String locale) =>
    DateFormat.MMMMEEEEd(locale).format(date);

/// How long ago [date] was, counted from [today]: "dziś", "wczoraj" or e.g.
/// "3 dni temu".
String formatDaysAgo(DateTime date, DateTime today, AppLocalizations l10n) {
  final todayDay = DateTime.utc(today.year, today.month, today.day);
  final thenDay = DateTime.utc(date.year, date.month, date.day);
  final days = todayDay.difference(thenDay).inDays;
  return switch (days) {
    0 => l10n.trainingChoiceToday,
    1 => l10n.trainingChoiceYesterday,
    _ => l10n.trainingChoiceDaysAgo(days),
  };
}
