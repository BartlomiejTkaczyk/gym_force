import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/core/values/stepped_range.dart';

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
/// days. Trainings beyond the days have no day yet.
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
  /// four trainings, on Monday, Wednesday and Friday at 18:00.
  factory TrainingWeek.initial(DateTime start) => TrainingWeek(
    start: start,
    trainingCount: 4,
    days: [
      for (final weekday in const [
        DateTime.monday,
        DateTime.wednesday,
        DateTime.friday,
      ])
        TrainingDay(weekday: weekday, startMinuteOfDay: _defaultStart),
    ],
  );

  /// 18:00, for a day added to a week without days.
  static const _defaultStart = 18 * 60;

  /// The Monday of the week [day] belongs to.
  static DateTime startOf(DateTime day) =>
      DateTime(day.year, day.month, day.day - (day.weekday - DateTime.monday));

  /// From the number of days to 7: a week never has fewer trainings than
  /// days with one.
  SteppedRange get trainingCountRange =>
      SteppedRange(min: max(1, days.length), max: 7);

  /// The plan with [count] trainings, kept in [trainingCountRange].
  TrainingWeek withTrainingCount(int count) =>
      copyWith(trainingCount: trainingCountRange.clamp(count));

  /// The plan with a training on [weekday] when [on], or without one. An
  /// added day starts at the same time as the nearest training day before
  /// it, or the first one after it; with one day more than trainings, the
  /// week gets one training more.
  TrainingWeek withDay(int weekday, {required bool on}) {
    final has = days.any((day) => day.weekday == weekday);
    if (has == on) return this;
    if (has) {
      return copyWith(
        days: [
          for (final day in days)
            if (day.weekday != weekday) day,
        ],
      );
    }

    final earlier = days.where((day) => day.weekday < weekday);
    final nearest = earlier.isNotEmpty ? earlier.last : days.firstOrNull;
    final added = [
      ...days,
      TrainingDay(
        weekday: weekday,
        startMinuteOfDay: nearest?.startMinuteOfDay ?? _defaultStart,
      ),
    ]..sort((a, b) => a.weekday.compareTo(b.weekday));
    return copyWith(
      days: added,
      trainingCount: max(trainingCount, added.length),
    );
  }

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
