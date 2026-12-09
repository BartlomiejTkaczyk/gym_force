import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'week_plan_view_model.g.dart';

/// The trainings of the week starting on [weekStart].
///
/// The week is made up and kept only in memory: nothing about a week's
/// trainings is stored yet.
@riverpod
class WeekPlanViewModel extends _$WeekPlanViewModel {
  @override
  WeekPlan build(DateTime weekStart) =>
      _sampleWeek(weekStart, ref.watch(todayProvider));

  /// Sets the training on [weekday] back to planned, or to done or missed.
  void setStatus(int weekday, WeekTrainingStatus status) {
    state = state.withTrainingChanged(
      weekday,
      (training) => switch (status) {
        WeekTrainingStatus.done => training.copyWith(
          status: status,
          finishedAt: DateTime.now(),
        ),
        _ => training.copyWith(
          status: status,
          startedAt: null,
          finishedAt: null,
        ),
      },
    );
  }

  /// Puts the training on [from] on [to]; null stands for a training
  /// without a day in [from], and for taking its day away in [to].
  void put({required int? from, required int? to}) {
    state = state.withTrainingPut(from: from, to: to);
  }

  /// Starts the training on [weekday] now.
  void start(int weekday) {
    state = state.withTrainingChanged(
      weekday,
      (training) => training.copyWith(
        status: WeekTrainingStatus.active,
        startedAt: DateTime.now(),
        finishedAt: null,
      ),
    );
  }
}

/// 18:00.
const _sampleStart = 18 * 60;

/// A week with a training today, two before it (one done, one missed), one
/// after it and one without a day. Another week has three, all done when
/// the week is over.
WeekPlan _sampleWeek(DateTime weekStart, DateTime today) {
  final isThisWeek = WeekPlan.startOf(today).isAtSameMomentAs(weekStart);
  final weekdays = isThisWeek
      ? [
          for (final weekday in [
            today.weekday - 2,
            today.weekday - 1,
            today.weekday,
            today.weekday + 2,
          ])
            if (weekday >= DateTime.monday && weekday <= DateTime.sunday)
              weekday,
        ]
      : const [DateTime.monday, DateTime.wednesday, DateTime.friday];

  WeekTrainingStatus statusOf(int weekday) {
    if (!isThisWeek) {
      return weekStart.isBefore(today)
          ? WeekTrainingStatus.done
          : WeekTrainingStatus.planned;
    }
    if (weekday >= today.weekday) return WeekTrainingStatus.planned;
    return weekday == today.weekday - 1
        ? WeekTrainingStatus.missed
        : WeekTrainingStatus.done;
  }

  return WeekPlan(
    start: weekStart,
    trainings: [
      for (final weekday in weekdays)
        WeekTraining(
          weekday: weekday,
          startMinuteOfDay: _sampleStart,
          status: statusOf(weekday),
        ),
      if (isThisWeek) const WeekTraining(),
    ],
  );
}
