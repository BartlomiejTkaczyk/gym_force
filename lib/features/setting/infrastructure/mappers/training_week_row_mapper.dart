import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_week.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Turns a stored week into the domain model.
extension TrainingWeekRowMapper on WeeklyTrainingScheduleRow {
  /// The plan with its [days], as the plan of the week starting on [start]:
  /// a week that was never set takes the plan of an earlier one.
  TrainingWeek toDomain(
    List<ScheduledTrainingDayRow> days, {
    required DateTime start,
  }) => TrainingWeek(
    start: start,
    trainingCount: trainingCount,
    days: [
      for (final day in days)
        TrainingDay(
          weekday: day.weekday,
          startMinuteOfDay: day.startMinuteOfDay,
        ),
    ],
  );
}

/// Turns the domain model into the rows to store.
extension TrainingWeekToRows on TrainingWeek {
  WeeklyTrainingSchedulesCompanion toRow({required DateTime updatedAt}) =>
      WeeklyTrainingSchedulesCompanion.insert(
        weekStartDate: start,
        trainingCount: trainingCount,
        updatedAt: Value(updatedAt),
      );

  List<ScheduledTrainingDaysCompanion> toDayRows({
    required DateTime updatedAt,
  }) => [
    for (final day in days)
      ScheduledTrainingDaysCompanion.insert(
        weekStartDate: start,
        weekday: day.weekday,
        startMinuteOfDay: day.startMinuteOfDay,
        updatedAt: Value(updatedAt),
      ),
  ];
}
