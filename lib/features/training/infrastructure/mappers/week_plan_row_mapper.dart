import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Turns a stored week into the domain model.
extension WeekPlanRowMapper on TrainingWeekRow {
  /// The trainings of the week starting on [start], which follows this
  /// week: one on each of [days], set to what its row says when it has
  /// one, and the rest without a day.
  WeekPlan toDomain(
    List<(TrainingDayRow, TrainingRow?)> days, {
    required DateTime start,
  }) => WeekPlan(
    start: start,
    trainings: [
      for (final (day, training) in days)
        WeekTraining(
          weekday: day.weekday,
          startMinuteOfDay: day.startMinuteOfDay,
          status: training == null
              ? WeekTrainingStatus.planned
              : WeekTrainingStatus.values.byName(training.status),
          startedAt: training?.startedAt,
          finishedAt: training?.finishedAt,
        ),
      for (var count = days.length; count < trainingCount; count++)
        const WeekTraining(),
    ],
  );
}

/// Turns the domain model into the rows to store.
extension WeekPlanToRows on WeekPlan {
  TrainingWeeksCompanion toWeekRow({required DateTime updatedAt}) =>
      TrainingWeeksCompanion.insert(
        weekStartDate: start,
        trainingCount: trainings.length,
        updatedAt: Value(updatedAt),
      );

  /// A row for each training with a day.
  List<TrainingDaysCompanion> toDayRows({required DateTime updatedAt}) => [
    for (final training in trainings)
      if (training.weekday case final weekday?)
        TrainingDaysCompanion.insert(
          weekStartDate: start,
          weekday: weekday,
          startMinuteOfDay: training.startMinuteOfDay ?? WeekPlan.defaultStart,
          updatedAt: Value(updatedAt),
        ),
  ];

  /// A row for each training going on, done or missed. One still ahead has
  /// none.
  List<TrainingsCompanion> toTrainingRows({required DateTime updatedAt}) => [
    for (final training in trainings)
      if (training.weekday case final weekday?
          when training.status != WeekTrainingStatus.planned)
        TrainingsCompanion.insert(
          trainingDate: dateOf(weekday),
          status: training.status.name,
          startedAt: Value(training.startedAt),
          finishedAt: Value(training.finishedAt),
          updatedAt: Value(updatedAt),
        ),
  ];
}
