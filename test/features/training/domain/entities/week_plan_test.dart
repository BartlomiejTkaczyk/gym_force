import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';

/// Monday, 14 December 2026.
final _monday = DateTime(2026, 12, 14);

const _mon = DateTime.monday;
const _wed = DateTime.wednesday;
const _thu = DateTime.thursday;
const _fri = DateTime.friday;
const _sat = DateTime.saturday;
const _sun = DateTime.sunday;

const _evening = 18 * 60;

/// A training of the week on [weekday] set to [status], with a log once
/// it is no longer planned.
WeekTraining _on(
  int weekday, [
  WeekTrainingStatus status = WeekTrainingStatus.planned,
  int startMinuteOfDay = _evening,
]) => WeekTraining(
  weekday: weekday,
  startMinuteOfDay: startMinuteOfDay,
  status: status,
  logId: status == WeekTrainingStatus.planned ? null : 'log-$weekday',
);

/// An extra training on [weekday] set to [status].
WeekTraining _extraOn(
  int weekday, [
  WeekTrainingStatus status = WeekTrainingStatus.done,
]) => WeekTraining(
  weekday: weekday,
  status: status,
  startedAt: DateTime(2026, 12, 13 + weekday, 17),
  finishedAt: status == WeekTrainingStatus.done
      ? DateTime(2026, 12, 13 + weekday, 18)
      : null,
  logId: 'extra-$weekday',
  isExtra: true,
);

/// A training without a day.
const _onMat = WeekTraining();

WeekPlan _week(List<WeekTraining> trainings, {List<WeekTraining>? extras}) =>
    WeekPlan(start: _monday, trainings: trainings, extras: extras ?? const []);

final _now = DateTime(2026, 12, 17, 19, 5);

void main() {
  test('the first week has four trainings, none on a day', () {
    final plan = WeekPlan.initial(_monday);

    expect(plan.trainings, List.filled(4, const WeekTraining()));
    expect(plan.withoutDayCount, 4);
    expect(plan.extras, isEmpty);
  });

  group('plannedToMoveOn', () {
    test('takes the nearest overdue training first', () {
      final plan = _week([_on(_mon), _on(_wed), _on(_sat)]);

      expect(plan.plannedToMoveOn(_fri), (from: _wed));
    });

    test('takes no training that was done or missed', () {
      final plan = _week([
        _on(_mon, WeekTrainingStatus.done),
        _on(_wed, WeekTrainingStatus.missed),
        _on(_sat),
      ]);

      expect(plan.plannedToMoveOn(_fri), (from: _sat));
    });

    test('takes an overdue training before one without a day', () {
      final plan = _week([_on(_wed), _onMat]);

      expect(plan.plannedToMoveOn(_fri), (from: _wed));
    });

    test('takes one without a day before one ahead', () {
      final plan = _week([_on(_sat), _onMat]);

      expect(plan.plannedToMoveOn(_thu), (from: null));
    });

    test('takes the nearest training ahead when there is nothing else', () {
      final plan = _week([_on(_sun), _on(_fri)]);

      expect(plan.plannedToMoveOn(_thu), (from: _fri));
    });

    test('gives null when no training is planned', () {
      final plan = _week([
        _on(_mon, WeekTrainingStatus.done),
        _on(_wed, WeekTrainingStatus.missed),
      ]);

      expect(plan.plannedToMoveOn(_thu), isNull);
    });
  });

  group('withPlannedMovedAndStarted', () {
    test('moves the overdue training to the day and starts it', () {
      final plan = _week([
        _on(_mon),
        _on(_wed, WeekTrainingStatus.planned, 17 * 60),
      ]);

      final moved = plan.withPlannedMovedAndStarted(
        _thu,
        _now,
        newLogId: 'new',
      );

      expect(moved.trainings, hasLength(2));
      expect(moved.trainingOn(_wed), isNull);
      expect(
        moved.trainingOn(_thu),
        const WeekTraining(
          weekday: _thu,
          startMinuteOfDay: 17 * 60,
          status: WeekTrainingStatus.active,
          logId: 'new',
        ).copyWith(startedAt: _now),
      );
      expect(moved.trainingOn(_mon), _on(_mon));
      expect(moved.extras, isEmpty);
    });

    test('gives a training without a day the day', () {
      final plan = _week([_on(_mon, WeekTrainingStatus.done), _onMat]);

      final moved = plan.withPlannedMovedAndStarted(
        _thu,
        _now,
        newLogId: 'new',
      );

      expect(moved.withoutDayCount, 0);
      expect(moved.trainingOn(_thu)?.status, WeekTrainingStatus.active);
      expect(moved.trainingOn(_thu)?.isExtra, isFalse);
    });

    test('starts an extra training when nothing is planned', () {
      final plan = _week([
        _on(_mon, WeekTrainingStatus.done),
        _on(_wed, WeekTrainingStatus.missed),
      ]);

      final moved = plan.withPlannedMovedAndStarted(
        _thu,
        _now,
        newLogId: 'new',
      );

      expect(moved.trainings, plan.trainings);
      expect(moved.extras, [
        WeekTraining(
          weekday: _thu,
          status: WeekTrainingStatus.active,
          startedAt: _now,
          logId: 'new',
          isExtra: true,
        ),
      ]);
      expect(moved.trainingOn(_thu), moved.extras.single);
    });

    test('changes nothing on a day with a training', () {
      final plan = _week([_on(_thu), _on(_sat)]);

      expect(
        plan.withPlannedMovedAndStarted(_thu, _now, newLogId: 'new'),
        plan,
      );
    });
  });

  group('withExtraStarted', () {
    test('changes nothing on a day with a training', () {
      final plan = _week([_on(_mon)], extras: [_extraOn(_thu)]);

      expect(plan.withExtraStarted(_mon, _now, newLogId: 'new'), plan);
      expect(plan.withExtraStarted(_thu, _now, newLogId: 'new'), plan);
    });
  });

  group('withStatus of an extra training', () {
    test('sets it done and keeps it extra', () {
      final plan = _week(
        [_on(_mon)],
        extras: [_extraOn(_thu, WeekTrainingStatus.active)],
      );

      final done = plan.withStatus(
        _thu,
        WeekTrainingStatus.done,
        _now,
        newLogId: 'new',
      );

      final extra = done.extras.single;
      expect(extra.status, WeekTrainingStatus.done);
      expect(extra.finishedAt, _now);
      expect(extra.logId, 'extra-$_thu');
      expect(extra.isExtra, isTrue);
      expect(done.trainings, plan.trainings);
    });

    test('takes it away when it goes back to the plan', () {
      final plan = _week([_on(_mon)], extras: [_extraOn(_thu)]);

      final undone = plan.withStatus(
        _thu,
        WeekTrainingStatus.planned,
        _now,
        newLogId: 'new',
      );

      expect(undone.extras, isEmpty);
      expect(undone.trainingOn(_thu), isNull);
      expect(undone.trainings, plan.trainings);
    });

    test('never sets it missed', () {
      final plan = _week([_on(_mon)], extras: [_extraOn(_thu)]);

      expect(
        plan.withStatus(_thu, WeekTrainingStatus.missed, _now, newLogId: 'new'),
        plan,
      );
    });
  });

  group('canPut', () {
    final plan = _week([_on(_mon), _onMat], extras: [_extraOn(_thu)]);

    test('keeps an extra training where it is', () {
      expect(plan.canPut(from: _thu, to: _fri), isFalse);
      expect(plan.canPut(from: _thu, to: null), isFalse);
    });

    test('puts nothing on the day of an extra training', () {
      expect(plan.canPut(from: _mon, to: _thu), isFalse);
      expect(plan.canPut(from: null, to: _thu), isFalse);
      expect(plan.withTrainingPut(from: _mon, to: _thu), plan);
    });
  });

  group('withExtraMadeRegular', () {
    test('puts it in place of a planned training on a day', () {
      final plan = _week(
        [
          _on(_mon, WeekTrainingStatus.done),
          _on(_fri, WeekTrainingStatus.planned, 17 * 60),
          _onMat,
        ],
        extras: [_extraOn(_thu)],
      );

      expect(plan.canMakeExtraRegular(from: _fri, extraDay: _thu), true);
      final made = plan.withExtraMadeRegular(from: _fri, extraDay: _thu);

      expect(made.extras, isEmpty);
      expect(made.trainings, hasLength(3));
      expect(made.trainingOn(_fri), isNull);
      expect(
        made.trainingOn(_thu),
        _extraOn(_thu).copyWith(isExtra: false, startMinuteOfDay: 17 * 60),
      );
      expect(made.withoutDayCount, 1);
    });

    test('puts it in place of a training without a day', () {
      final plan = _week(
        [_on(_mon, WeekTrainingStatus.planned, 7 * 60), _onMat],
        extras: [_extraOn(_thu)],
      );

      final made = plan.withExtraMadeRegular(from: null, extraDay: _thu);

      expect(made.withoutDayCount, 0);
      expect(made.trainings, hasLength(2));
      final training = made.trainingOn(_thu)!;
      expect(training.isExtra, isFalse);
      expect(training.status, WeekTrainingStatus.done);
      expect(training.logId, 'extra-$_thu');
      // As a training that gets its first day: the time of the day before.
      expect(training.startMinuteOfDay, 7 * 60);
    });

    test('waits until the extra training is done', () {
      final plan = _week(
        [_on(_fri)],
        extras: [_extraOn(_thu, WeekTrainingStatus.active)],
      );

      expect(plan.canMakeExtraRegular(from: _fri, extraDay: _thu), isFalse);
      expect(plan.withExtraMadeRegular(from: _fri, extraDay: _thu), plan);
    });

    test('takes only a training still planned', () {
      final plan = _week(
        [
          _on(_mon, WeekTrainingStatus.done),
          _on(_wed, WeekTrainingStatus.missed),
        ],
        extras: [_extraOn(_thu)],
      );

      expect(plan.canMakeExtraRegular(from: _mon, extraDay: _thu), isFalse);
      expect(plan.canMakeExtraRegular(from: _wed, extraDay: _thu), isFalse);
      expect(plan.canMakeExtraRegular(from: null, extraDay: _thu), isFalse);
    });

    test('needs an extra training on the day', () {
      final plan = _week([_on(_mon), _on(_thu, WeekTrainingStatus.done)]);

      expect(plan.canMakeExtraRegular(from: _mon, extraDay: _thu), isFalse);
      expect(plan.canMakeExtraRegular(from: _mon, extraDay: _fri), isFalse);
    });
  });
}
