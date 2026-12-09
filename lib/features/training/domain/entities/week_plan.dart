import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';

part 'week_plan.freezed.dart';

/// One training of a week.
@freezed
abstract class WeekTraining with _$WeekTraining {
  const factory WeekTraining({
    /// [DateTime.monday] (1) to [DateTime.sunday] (7); null while the
    /// training has no day yet.
    int? weekday,

    /// Minutes since midnight, e.g. 1080 for 18:00; null without a day.
    int? startMinuteOfDay,
    @Default(WeekTrainingStatus.planned) WeekTrainingStatus status,
    DateTime? startedAt,
    DateTime? finishedAt,
  }) = _WeekTraining;

  const WeekTraining._();

  /// How long the training took; null unless both its start and its end
  /// are known.
  Duration? get duration {
    final started = startedAt;
    final finished = finishedAt;
    if (started == null || finished == null) return null;
    return finished.difference(started);
  }
}

/// The trainings of one week.
@freezed
abstract class WeekPlan with _$WeekPlan {
  const factory WeekPlan({
    /// The Monday the week starts on.
    required DateTime start,

    /// One per day at most; the ones without a day come in any place.
    required List<WeekTraining> trainings,
  }) = _WeekPlan;

  const WeekPlan._();

  /// The Monday of the week [day] belongs to.
  static DateTime startOf(DateTime day) =>
      DateTime(day.year, day.month, day.day - (day.weekday - DateTime.monday));

  /// The date of [weekday] in this week.
  DateTime dateOf(int weekday) =>
      DateTime(start.year, start.month, start.day + weekday - DateTime.monday);

  /// The training on [weekday], or null on a day off.
  WeekTraining? trainingOn(int weekday) =>
      trainings.where((training) => training.weekday == weekday).firstOrNull;

  /// How many trainings have no day yet.
  int get withoutDayCount =>
      trainings.where((training) => training.weekday == null).length;

  /// The plan with the training on [weekday] changed by [change].
  WeekPlan withTrainingChanged(
    int weekday,
    WeekTraining Function(WeekTraining training) change,
  ) => copyWith(
    trainings: [
      for (final training in trainings)
        training.weekday == weekday ? change(training) : training,
    ],
  );

  /// Whether the training on [from] can be put on [to]. Null stands for a
  /// training without a day in [from], and for taking its day away in [to].
  ///
  /// A training going on stays where it is and nothing is put on its day.
  /// A training without a day goes only on a day off.
  bool canPut({required int? from, required int? to}) {
    if (from == to) return true;
    if (_isGoingOn(from) || _isGoingOn(to)) return false;
    if (to == null) return true;
    return from != null || trainingOn(to) == null;
  }

  /// The plan with the training on [from] put on [to], as far as [canPut]
  /// allows it; null stands for the same as there.
  ///
  /// Moved to another day, the training keeps what it was set to and its
  /// start time; a training already on that day takes its place. With its
  /// day taken away it is planned again. One that gets its first day starts
  /// at the time of the nearest training day before it, or else of the
  /// first one after it.
  WeekPlan withTrainingPut({required int? from, required int? to}) {
    if (from == to || !canPut(from: from, to: to)) return this;
    if (to == null) {
      return withTrainingChanged(from!, (_) => const WeekTraining());
    }

    if (from == null) {
      final spare = trainings.indexWhere(
        (training) => training.weekday == null,
      );
      if (spare == -1) return this;
      return copyWith(
        trainings: [
          ...trainings.take(spare),
          WeekTraining(weekday: to, startMinuteOfDay: _startTimeFor(to)),
          ...trainings.skip(spare + 1),
        ],
      );
    }

    return copyWith(
      trainings: [
        for (final training in trainings)
          if (training.weekday == from)
            training.copyWith(weekday: to)
          else if (training.weekday == to)
            training.copyWith(weekday: from)
          else
            training,
      ],
    );
  }

  bool _isGoingOn(int? weekday) =>
      weekday != null &&
      trainingOn(weekday)?.status == WeekTrainingStatus.active;

  /// 18:00, for the first training day of a week.
  static const _defaultStart = 18 * 60;

  int _startTimeFor(int weekday) {
    final days = [
      for (final training in trainings)
        if (training.weekday != null) training,
    ]..sort((a, b) => a.weekday!.compareTo(b.weekday!));
    final earlier = days.where((training) => training.weekday! < weekday);
    final nearest = earlier.isNotEmpty ? earlier.last : days.firstOrNull;
    return nearest?.startMinuteOfDay ?? _defaultStart;
  }
}
