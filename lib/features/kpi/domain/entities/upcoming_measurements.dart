import 'package:health_force_mockup/features/kpi/domain/entities/measurement_plan.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/plan_progress.dart';
import 'package:health_force_mockup/features/kpi/domain/enums/measurement_kind.dart';
import 'package:health_force_mockup/features/kpi/domain/values/calendar_day.dart';

/// The measurements to take on one day; or, when [isLate], all those whose
/// day has passed.
class UpcomingDay {
  const UpcomingDay({
    required this.date,
    required this.isLate,
    required this.kinds,
  });

  /// The day; for the late ones the day of the first of them.
  final DateTime date;
  final bool isLate;
  final List<MeasurementKind> kinds;
}

/// What is to be measured next, by day: the late ones together first, then
/// the days from [today] on, soonest first.
///
/// The weight comes on the next day to weigh on: today, or after today once
/// weighed today. The waist, the circumferences and the photos come a set
/// number of days after the last one, and today when there is none yet. A
/// summary comes after every four weeks of a plan with a start.
List<UpcomingDay> upcomingMeasurements({
  required MeasurementPlan plan,
  required DateTime today,
  required DateTime? lastWeightDate,
  required DateTime? lastWaistDate,
  required DateTime? lastCircumferenceDate,
  required DateTime? lastPhotoDate,
}) {
  final start = plan.planStartDate;
  final due = <(MeasurementKind, DateTime)>[
    if (_nextWeighDay(plan.weighDays, lastWeightDate, today) case final day?)
      (MeasurementKind.weight, day),
    (
      MeasurementKind.waist,
      lastWaistDate?.plusDays(plan.waistEveryDays) ?? today,
    ),
    (
      MeasurementKind.circumferences,
      lastCircumferenceDate?.plusDays(plan.circumferenceEveryDays) ?? today,
    ),
    (
      MeasurementKind.photos,
      lastPhotoDate?.plusDays(plan.photosEveryDays) ?? today,
    ),
    if (start != null)
      if (PlanProgress(startDate: start, today: today).nextSummaryDate
          case final day?)
        (MeasurementKind.summary, day),
  ];

  final late = [
    for (final (kind, date) in due)
      if (today.daysUntil(date) < 0) (kind, date),
  ];
  final ahead = <int, List<MeasurementKind>>{};
  for (final (kind, date) in due) {
    final days = today.daysUntil(date);
    if (days >= 0) ahead.putIfAbsent(days, () => []).add(kind);
  }

  return [
    if (late.isNotEmpty)
      UpcomingDay(
        date: late
            .map((entry) => entry.$2)
            .reduce((a, b) => a.isBefore(b) ? a : b),
        isLate: true,
        kinds: [for (final (kind, _) in late) kind],
      ),
    for (final days in ahead.keys.toList()..sort())
      UpcomingDay(
        date: today.plusDays(days),
        isLate: false,
        kinds: ahead[days]!,
      ),
  ];
}

/// The next of [weighDays] from [today] on; from tomorrow on once weighed
/// today. Null when no day is chosen.
DateTime? _nextWeighDay(
  Set<int> weighDays,
  DateTime? lastDate,
  DateTime today,
) {
  final from = lastDate != null && lastDate.isSameDay(today) ? 1 : 0;
  for (var i = from; i < from + 7; i++) {
    final day = today.plusDays(i);
    if (weighDays.contains(day.weekday)) return day;
  }
  return null;
}
