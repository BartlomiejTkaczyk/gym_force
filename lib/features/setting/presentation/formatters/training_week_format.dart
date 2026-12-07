import 'package:health_force_mockup/features/setting/domain/entities/training_week.dart';
import 'package:health_force_mockup/shared/ui/formatters/time_format.dart';
import 'package:health_force_mockup/shared/ui/formatters/weekday_names.dart';
import 'package:intl/intl.dart';

/// The days of the week starting on [start], e.g. "7–13 grudnia" or
/// "29 grudnia – 4 stycznia".
String formatWeekRange(DateTime start, String locale) {
  final end = DateTime(start.year, start.month, start.day + 6);
  final dayAndMonth = DateFormat('d MMMM', locale);
  if (start.month != end.month) {
    return '${dayAndMonth.format(start)} – ${dayAndMonth.format(end)}';
  }
  return '${start.day}–${dayAndMonth.format(end)}';
}

/// The plan in one line, e.g. "4 treningi · pon., śr., pt. · 18:00". The
/// time is left out when the days start at different times.
String formatTrainingWeek(TrainingWeek week) {
  final count = '${week.trainingCount} ${_trainings(week.trainingCount)}';
  final days = week.days;
  if (days.isEmpty) return '$count · bez dni treningowych';

  final names = days
      .map((day) => WeekdayNames.abbreviated(day.weekday))
      .join(', ');
  final sameTime = days.every(
    (day) => day.startMinuteOfDay == days.first.startMinuteOfDay,
  );
  if (!sameTime) return '$count · $names';
  return '$count · $names · ${formatMinuteOfDay(days.first.startMinuteOfDay)}';
}

/// "trening", "treningi" or "treningów", to follow [count] (1 to 7).
String _trainings(int count) => switch (count) {
  1 => 'trening',
  2 || 3 || 4 => 'treningi',
  _ => 'treningów',
};
