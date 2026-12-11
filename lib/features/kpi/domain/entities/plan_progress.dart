import 'package:health_force_mockup/features/kpi/domain/values/calendar_day.dart';

/// Where a day falls in the 12-week plan that starts on [startDate].
class PlanProgress {
  const PlanProgress({required this.startDate, required this.today});

  /// The weeks of the plan.
  static const planWeeks = 12;

  /// A summary comes after every this many weeks.
  static const summaryEveryWeeks = 4;

  final DateTime startDate;
  final DateTime today;

  /// Whether the plan has not begun yet.
  bool get isBeforeStart => startDate.daysUntil(today) < 0;

  /// Whether all the weeks of the plan are over.
  bool get isOver => startDate.daysUntil(today) >= planWeeks * 7;

  /// The week of the plan [today] is in, from 1; 0 before the start, and
  /// past [planWeeks] once the plan is over.
  int get week {
    final days = startDate.daysUntil(today);
    return days < 0 ? 0 : days ~/ 7 + 1;
  }

  /// The week of the plan [date] is in, from 1; null outside the plan.
  int? weekOf(DateTime date) {
    final days = startDate.daysUntil(date);
    if (days < 0 || days >= planWeeks * 7) return null;
    return days ~/ 7 + 1;
  }

  /// The days of the summaries: the day after weeks 4, 8 and 12.
  List<DateTime> get summaryDates => [
    for (
      var weeks = summaryEveryWeeks;
      weeks <= planWeeks;
      weeks += summaryEveryWeeks
    )
      startDate.plusDays(weeks * 7),
  ];

  /// The first summary on [today] or after it; null when all are behind.
  DateTime? get nextSummaryDate {
    for (final date in summaryDates) {
      if (today.daysUntil(date) >= 0) return date;
    }
    return null;
  }
}
