import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';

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

    /// When it was started; null when it was not, also for one set done by
    /// hand.
    DateTime? startedAt,

    /// When it was ended or set done.
    DateTime? finishedAt,

    /// The id under which what became of it is kept, with what was done in
    /// it; null while it is planned.
    String? logId,

    /// Whether it is an extra training: one done on a day without a
    /// training in the plan, beside the trainings of the week.
    @Default(false) bool isExtra,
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

  /// The training started at [now]. One still planned gets [newLogId].
  WeekTraining started(DateTime now, {required String newLogId}) => copyWith(
    status: WeekTrainingStatus.active,
    startedAt: now,
    finishedAt: null,
    logId: logId ?? newLogId,
  );

  /// The training set by hand at [now] to [status]; one still planned gets
  /// [newLogId]. Set done, it ends at [now] and keeps its start, if it has
  /// one; missed, it loses its times. Back in the plan, it is as if it
  /// never was: it loses its times and what was done in it.
  WeekTraining withStatus(
    WeekTrainingStatus status,
    DateTime now, {
    required String newLogId,
  }) {
    if (status == this.status) return this;
    return switch (status) {
      WeekTrainingStatus.active => started(now, newLogId: newLogId),
      WeekTrainingStatus.done => copyWith(
        status: status,
        finishedAt: now,
        logId: logId ?? newLogId,
      ),
      WeekTrainingStatus.missed => copyWith(
        status: status,
        startedAt: null,
        finishedAt: null,
        logId: logId ?? newLogId,
      ),
      WeekTrainingStatus.planned => WeekTraining(
        weekday: weekday,
        startMinuteOfDay: startMinuteOfDay,
      ),
    };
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

    /// The extra trainings, each on a day without one of [trainings]:
    /// going on or done. They are not counted among the trainings of the
    /// week.
    @Default([]) List<WeekTraining> extras,
  }) = _WeekPlan;

  const WeekPlan._();

  /// The plan of the week starting on [start] before any week is set: four
  /// trainings, three of them on Monday, Wednesday and Friday at 18:00.
  factory WeekPlan.initial(DateTime start) => WeekPlan(
    start: start,
    trainings: [
      for (final weekday in const [
        DateTime.monday,
        DateTime.wednesday,
        DateTime.friday,
      ])
        WeekTraining(weekday: weekday, startMinuteOfDay: defaultStart),
      const WeekTraining(),
    ],
  );

  /// 18:00, for the first training day of a week.
  static const defaultStart = 18 * 60;

  /// The Monday of the week [day] belongs to.
  static DateTime startOf(DateTime day) =>
      DateTime(day.year, day.month, day.day - (day.weekday - DateTime.monday));

  /// The date of [weekday] in this week.
  DateTime dateOf(int weekday) =>
      DateTime(start.year, start.month, start.day + weekday - DateTime.monday);

  /// The training on [weekday], of the week or extra, or null on a day off.
  WeekTraining? trainingOn(int weekday) =>
      trainings.where((training) => training.weekday == weekday).firstOrNull ??
      _extraOn(weekday);

  /// How many trainings have no day yet.
  int get withoutDayCount =>
      trainings.where((training) => training.weekday == null).length;

  /// The plan with the training on [weekday] started at [now]; one still
  /// planned gets [newLogId].
  WeekPlan withTrainingStarted(
    int weekday,
    DateTime now, {
    required String newLogId,
  }) => _withTrainingChanged(
    weekday,
    (training) => training.started(now, newLogId: newLogId),
  );

  /// The plan with the training on [weekday] set by hand at [now] to
  /// [status]; one still planned gets [newLogId].
  ///
  /// An extra training has no place in the plan to go back to: set back to
  /// planned, it is gone, with what was done in it. It is never missed, as
  /// it was done or is going on.
  WeekPlan withStatus(
    int weekday,
    WeekTrainingStatus status,
    DateTime now, {
    required String newLogId,
  }) {
    if (_extraOn(weekday) != null) {
      switch (status) {
        case WeekTrainingStatus.planned:
          return copyWith(
            extras: [
              for (final extra in extras)
                if (extra.weekday != weekday) extra,
            ],
          );
        case WeekTrainingStatus.missed:
          return this;
        case WeekTrainingStatus.active || WeekTrainingStatus.done:
          break;
      }
    }
    return _withTrainingChanged(
      weekday,
      (training) => training.withStatus(status, now, newLogId: newLogId),
    );
  }

  /// Where the training to move to [weekday] comes from: the nearest
  /// planned training on a day before it, or else one without a day, or
  /// else the nearest planned training on a day after it. [from] is null
  /// for one without a day. Null when the week has no training still
  /// planned on another day or without one.
  ({int? from})? plannedToMoveOn(int weekday) {
    final planned = [
      for (final training in trainings)
        if (training
            case WeekTraining(
              weekday: final day?,
              status: WeekTrainingStatus.planned,
            )
            when day != weekday)
          day,
    ]..sort();
    final overdue = planned.where((day) => day < weekday);
    if (overdue.isNotEmpty) return (from: overdue.last);
    if (withoutDayCount > 0) return (from: null);
    final ahead = planned.where((day) => day > weekday);
    if (ahead.isNotEmpty) return (from: ahead.first);
    return null;
  }

  /// The plan with an extra training on [weekday] started at [now], with
  /// [newLogId]. Nothing changes on a day that has a training.
  WeekPlan withExtraStarted(
    int weekday,
    DateTime now, {
    required String newLogId,
  }) {
    if (trainingOn(weekday) != null) return this;
    return copyWith(
      extras: [
        ...extras,
        WeekTraining(
          weekday: weekday,
          isExtra: true,
        ).started(now, newLogId: newLogId),
      ],
    );
  }

  /// The plan with the training [plannedToMoveOn] gives for [weekday] put
  /// on it and started at [now], with [newLogId]; when there is none, with
  /// an extra training started there. Nothing changes on a day that has a
  /// training.
  WeekPlan withPlannedMovedAndStarted(
    int weekday,
    DateTime now, {
    required String newLogId,
  }) {
    if (trainingOn(weekday) != null) return this;
    final place = plannedToMoveOn(weekday);
    if (place == null) {
      return withExtraStarted(weekday, now, newLogId: newLogId);
    }
    return withTrainingPut(
      from: place.from,
      to: weekday,
    ).withTrainingStarted(weekday, now, newLogId: newLogId);
  }

  /// Whether the training on [from] can take the place of the extra
  /// training on [extraDay], which then becomes a training of the week.
  /// Null stands for a training without a day.
  ///
  /// The training must be still planned and the extra training done.
  bool canMakeExtraRegular({required int? from, required int extraDay}) {
    if (_extraOn(extraDay)?.status != WeekTrainingStatus.done) return false;
    if (from == null) return withoutDayCount > 0;
    final training = trainings
        .where((training) => training.weekday == from)
        .firstOrNull;
    return training?.status == WeekTrainingStatus.planned;
  }

  /// The plan with the extra training on [extraDay] made a training of the
  /// week in place of the training on [from], as far as
  /// [canMakeExtraRegular] allows it; null stands for a training without a
  /// day.
  ///
  /// The extra training keeps what it was set to and what was done in it;
  /// the training on [from] is gone, so the week keeps its number of
  /// trainings. It starts at the time of the training on [from], or else as
  /// a training that gets its first day.
  WeekPlan withExtraMadeRegular({required int? from, required int extraDay}) {
    if (!canMakeExtraRegular(from: from, extraDay: extraDay)) return this;
    final extra = _extraOn(extraDay)!;
    final replaced = trainings.indexWhere(
      (training) => training.weekday == from,
    );
    return copyWith(
      trainings: [
        ...trainings.take(replaced),
        extra.copyWith(
          isExtra: false,
          startMinuteOfDay:
              trainings[replaced].startMinuteOfDay ?? _startTimeFor(extraDay),
        ),
        ...trainings.skip(replaced + 1),
      ],
      extras: [
        for (final other in extras)
          if (other.weekday != extraDay) other,
      ],
    );
  }

  /// Whether the training on [from] can be put on [to]. Null stands for a
  /// training without a day in [from], and for taking its day away in [to].
  ///
  /// A training going on stays where it is and nothing is put on its day.
  /// An extra training stays too, and on its day a training is put only by
  /// [withExtraMadeRegular]. A training without a day goes only on a day
  /// off.
  bool canPut({required int? from, required int? to}) {
    if (from == to) return true;
    if (_isGoingOn(from) || _isGoingOn(to)) return false;
    if (_isExtra(from) || _isExtra(to)) return false;
    if (to == null) return true;
    return from != null || trainingOn(to) == null;
  }

  /// The plan with the training on [from] put on [to], as far as [canPut]
  /// allows it; null stands for the same as there.
  ///
  /// Moved to another day, the training keeps what it was set to, what was
  /// done in it and its start time; a training already on that day takes
  /// its place. With its day taken away it is planned again and loses what
  /// was done in it. One that gets its first day starts
  /// at the time of the nearest training day before it, or else of the
  /// first one after it.
  WeekPlan withTrainingPut({required int? from, required int? to}) {
    if (from == to || !canPut(from: from, to: to)) return this;
    if (to == null) {
      return _withTrainingChanged(from!, (_) => const WeekTraining());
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

  /// The plan with the training on [weekday], of the week or extra,
  /// changed by [change].
  WeekPlan _withTrainingChanged(
    int weekday,
    WeekTraining Function(WeekTraining training) change,
  ) => copyWith(
    trainings: [
      for (final training in trainings)
        training.weekday == weekday ? change(training) : training,
    ],
    extras: [
      for (final extra in extras)
        extra.weekday == weekday ? change(extra) : extra,
    ],
  );

  WeekTraining? _extraOn(int weekday) =>
      extras.where((extra) => extra.weekday == weekday).firstOrNull;

  bool _isExtra(int? weekday) => weekday != null && _extraOn(weekday) != null;

  bool _isGoingOn(int? weekday) =>
      weekday != null &&
      trainingOn(weekday)?.status == WeekTrainingStatus.active;

  int _startTimeFor(int weekday) {
    final days = [
      for (final training in trainings)
        if (training.weekday != null) training,
    ]..sort((a, b) => a.weekday!.compareTo(b.weekday!));
    final earlier = days.where((training) => training.weekday! < weekday);
    final nearest = earlier.isNotEmpty ? earlier.last : days.firstOrNull;
    return nearest?.startMinuteOfDay ?? defaultStart;
  }
}
