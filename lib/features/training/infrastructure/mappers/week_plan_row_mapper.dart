import 'package:drift/drift.dart';
import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';
import 'package:gym_force/shared/database/app_database.dart';

/// Turns a stored week into the domain model.
extension WeekPlanRowMapper on WeeklyTrainingScheduleRow {
  /// The trainings of the week starting on [start], which follows this
  /// week: one on each of [days], set to what its log says when it has
  /// one, and the rest without a day.
  WeekPlan toDomain(
    List<(ScheduledTrainingDayRow, TrainingLogRow?)> days, {
    required DateTime start,
  }) => WeekPlan(
    start: start,
    trainings: [
      for (final (day, log) in days)
        WeekTraining(
          weekday: day.weekday,
          startMinuteOfDay: day.startMinuteOfDay,
          status: log == null
              ? WeekTrainingStatus.planned
              : WeekTrainingStatus.values.byName(log.status),
          startedAt: log?.startedAt,
          finishedAt: log?.finishedAt,
          logId: log?.id,
        ),
      for (var count = days.length; count < trainingCount; count++)
        const WeekTraining(),
    ],
  );
}

/// Puts what became of the trainings on a week that was never set.
extension WeekPlanWithLogRows on WeekPlan {
  /// The plan with each training on a day set to what [logs] say about
  /// that day.
  WeekPlan withLogRows(List<TrainingLogRow> logs) => copyWith(
    trainings: [
      for (final training in trainings)
        switch (training.weekday) {
          final weekday? => switch (logs
              .where((log) => log.trainingDate == dateOf(weekday))
              .firstOrNull) {
            final log? => training.copyWith(
              status: WeekTrainingStatus.values.byName(log.status),
              startedAt: log.startedAt,
              finishedAt: log.finishedAt,
              logId: log.id,
            ),
            null => training,
          },
          null => training,
        },
    ],
  );
}

/// Puts the extra trainings on a week.
extension WeekPlanWithExtraRows on WeekPlan {
  /// The plan with an extra training for each log of [logs] marked as
  /// extra, on a day without a training of the week. One on such a day
  /// already counts as that day's training.
  WeekPlan withExtraRows(List<TrainingLogRow> logs) {
    final days = {for (final training in trainings) ?training.weekday};
    return copyWith(
      extras: [
        for (final log in logs)
          if (log.isExtra && !days.contains(log.trainingDate.weekday))
            WeekTraining(
              weekday: log.trainingDate.weekday,
              status: WeekTrainingStatus.values.byName(log.status),
              startedAt: log.startedAt,
              finishedAt: log.finishedAt,
              logId: log.id,
              isExtra: true,
            ),
      ],
    );
  }
}

/// Turns the domain model, or what changed in it, into the rows to store.
extension WeekPlanToRows on WeekPlan {
  /// Whether the number of trainings, the days with one or their start
  /// times differ from those of [other].
  bool hasOtherScheduleThan(WeekPlan other) {
    final days = _scheduledDays;
    final otherDays = other._scheduledDays;
    return trainings.length != other.trainings.length ||
        days.length != otherDays.length ||
        days.entries.any((day) => otherDays[day.key] != day.value);
  }

  WeeklyTrainingSchedulesCompanion toScheduleRow({
    required DateTime updatedAt,
  }) => WeeklyTrainingSchedulesCompanion.insert(
    weekStartDate: start,
    trainingCount: trainings.length,
    updatedAt: Value(updatedAt),
  );

  /// A row for each training with a day.
  List<ScheduledTrainingDaysCompanion> toDayRows({
    required DateTime updatedAt,
  }) => [
    for (final MapEntry(key: weekday, value: startMinuteOfDay)
        in _scheduledDays.entries)
      ScheduledTrainingDaysCompanion.insert(
        weekStartDate: start,
        weekday: weekday,
        startMinuteOfDay: startMinuteOfDay,
        updatedAt: Value(updatedAt),
      ),
  ];

  /// The ids of the logs of trainings [previous] had going on, done or
  /// missed, that this plan has back in the plan or without a day.
  List<String> logIdsGoneSince(WeekPlan previous) {
    final logged = _logged;
    return [
      for (final logId in previous._logged.keys)
        if (!logged.containsKey(logId)) logId,
    ];
  }

  /// A row for each training going on, done or missed that is new since
  /// [previous] or changed in it, extra ones too. The plan chosen for it
  /// and the exercise open are left out, so storing the rows keeps them.
  List<TrainingLogsCompanion> toLogRowsChangedSince(
    WeekPlan previous, {
    required DateTime updatedAt,
  }) {
    final before = previous._logged;
    return [
      for (final MapEntry(key: logId, value: training) in _logged.entries)
        if (before[logId] != training)
          TrainingLogsCompanion.insert(
            id: logId,
            trainingDate: dateOf(training.weekday!),
            status: training.status.name,
            startedAt: Value(training.startedAt),
            finishedAt: Value(training.finishedAt),
            isExtra: Value(training.isExtra),
            updatedAt: Value(updatedAt),
          ),
    ];
  }

  /// The start time of each day with a training, by weekday.
  Map<int, int> get _scheduledDays => {
    for (final training in trainings)
      ?training.weekday: training.startMinuteOfDay ?? WeekPlan.defaultStart,
  };

  /// The trainings on a day going on, done or missed, extra ones too, by
  /// the id of their log. One still ahead has no log.
  Map<String, WeekTraining> get _logged => {
    for (final training in [...trainings, ...extras])
      if (training case WeekTraining(weekday: _?, logId: final logId?)
          when training.status != WeekTrainingStatus.planned)
        logId: training,
  };
}
