import 'package:gym_force/features/setting/domain/entities/training_week.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:intl/intl.dart';

/// The first and last day of the week, formatted in the app's language.
String formatWeekRange(DateTime start, AppLocalizations l10n) {
  final end = DateTime(start.year, start.month, start.day + 6);
  final dayAndMonth = DateFormat.MMMMd(l10n.localeName);
  if (start.month != end.month) {
    return '${dayAndMonth.format(start)} – ${dayAndMonth.format(end)}';
  }

  final day = DateFormat.d(l10n.localeName);
  return dayAndMonth.pattern!.startsWith('d')
      ? '${day.format(start)}–${dayAndMonth.format(end)}'
      : '${dayAndMonth.format(start)}–${day.format(end)}';
}

/// The workout count, days and shared start time on the Profile screen.
String formatTrainingWeek(
  TrainingWeek week,
  AppLocalizations l10n, {
  required String Function(int) formatTime,
}) {
  final count = l10n.settingTrainingWorkoutCount(week.trainingCount);
  final days = week.days;
  if (days.isEmpty) return '$count · ${l10n.settingTrainingNoDays}';

  final weekdays = WeekdayNames(l10n);
  final names = days.map((day) => weekdays.abbreviated(day.weekday)).join(', ');
  final start = days.first.startMinuteOfDay;
  final sameTime = days.every((day) => day.startMinuteOfDay == start);
  if (!sameTime) return '$count · $names';
  return '$count · $names · ${formatTime(start)}';
}
