import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gym_force/core/values/stepped_range.dart';

part 'training_week.freezed.dart';

/// A day of the week with a training and when the training starts.
@freezed
abstract class TrainingDay with _$TrainingDay {
  const factory TrainingDay({
    /// [DateTime.monday] (1) to [DateTime.sunday] (7).
    required int weekday,

    /// Minutes since midnight, e.g. 1080 for 18:00.
    required int startMinuteOfDay,
  }) = _TrainingDay;
}

/// The training plan of one week: how many trainings it has and on which
/// days. Trainings beyond the days have no day yet. The days are set on
/// Home, by putting the trainings on them; here only their start times
/// change.
@freezed
abstract class TrainingWeek with _$TrainingWeek {
  const factory TrainingWeek({
    /// The Monday the week starts on.
    required DateTime start,
    required int trainingCount,

    /// Monday first, one per day at most.
    required List<TrainingDay> days,
  }) = _TrainingWeek;

  const TrainingWeek._();

  /// The plan of the week starting on [start] before any week is set:
  /// four trainings, none of them on a day yet.
  factory TrainingWeek.initial(DateTime start) =>
      TrainingWeek(start: start, trainingCount: 4, days: const []);

  /// The Monday of the week [day] belongs to.
  static DateTime startOf(DateTime day) =>
      DateTime(day.year, day.month, day.day - (day.weekday - DateTime.monday));

  /// From the number of days with a training to 7: a week never has fewer
  /// trainings than days with one.
  SteppedRange get trainingCountRange =>
      SteppedRange(min: max(1, days.length), max: 7);

  /// The plan with [count] trainings, kept in [trainingCountRange].
  TrainingWeek withTrainingCount(int count) =>
      copyWith(trainingCount: trainingCountRange.clamp(count));

  /// The plan with the training on [weekday] starting at [minuteOfDay].
  TrainingWeek withStartTime(int weekday, int minuteOfDay) => copyWith(
    days: [
      for (final day in days)
        day.weekday == weekday
            ? day.copyWith(startMinuteOfDay: minuteOfDay.clamp(0, 24 * 60 - 1))
            : day,
    ],
  );
}
