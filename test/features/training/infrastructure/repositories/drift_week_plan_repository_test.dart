import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';
import 'package:gym_force/features/training/infrastructure/repositories/drift_week_plan_repository.dart';
import 'package:gym_force/shared/database/app_database.dart';

final _weekBefore = DateTime(2026, 12, 7);
final _thisWeek = DateTime(2026, 12, 14);
final _nextWeek = DateTime(2026, 12, 21);

/// Thursday of this week, 19:05.
final _now = DateTime(2026, 12, 17, 19, 5);

const _mon = DateTime.monday;
const _wed = DateTime.wednesday;
const _thu = DateTime.thursday;
const _fri = DateTime.friday;

void main() {
  late AppDatabase database;
  late DriftWeekPlanRepository repository;

  setUp(() {
    database = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    repository = DriftWeekPlanRepository(database);
  });
  tearDown(() => database.close());

  Future<WeekPlan> read(DateTime start) => repository.watchWeek(start).first;

  /// Stores [change] made to the week starting on [start].
  Future<void> change(
    DateTime start,
    WeekPlan Function(WeekPlan plan) change,
  ) async {
    final plan = await read(start);
    expect(
      await repository.save(change(plan), previous: plan),
      isA<Ok<void>>(),
    );
  }

  test('a week never set has four trainings without a day', () async {
    expect(await read(_thisWeek), WeekPlan.initial(_thisWeek));
  });

  test('a training put on a day stays there in the weeks after', () async {
    await change(
      _thisWeek,
      (plan) => plan.withTrainingPut(from: null, to: DateTime.wednesday),
    );

    for (final start in [_thisWeek, _nextWeek]) {
      final plan = await read(start);
      expect(
        plan.trainingOn(DateTime.wednesday),
        const WeekTraining(
          weekday: DateTime.wednesday,
          startMinuteOfDay: WeekPlan.defaultStart,
        ),
      );
      expect(plan.withoutDayCount, 3);
    }
    expect(await read(_weekBefore), WeekPlan.initial(_weekBefore));
  });

  test('a training moved in a later week leaves the weeks before', () async {
    await change(
      _thisWeek,
      (plan) => plan.withTrainingPut(from: null, to: DateTime.wednesday),
    );
    await change(
      _nextWeek,
      (plan) =>
          plan.withTrainingPut(from: DateTime.wednesday, to: DateTime.friday),
    );

    expect((await read(_thisWeek)).trainingOn(DateTime.wednesday), isNotNull);
    expect((await read(_thisWeek)).trainingOn(DateTime.friday), isNull);
    expect((await read(_nextWeek)).trainingOn(DateTime.friday), isNotNull);
    expect((await read(_nextWeek)).trainingOn(DateTime.wednesday), isNull);
  });

  group('extra trainings', () {
    /// This week with trainings on [weekdays] and the rest on the mat.
    Future<void> setDays(List<int> weekdays) async {
      for (final weekday in weekdays) {
        await change(
          _thisWeek,
          (plan) => plan.withTrainingPut(from: null, to: weekday),
        );
      }
    }

    /// Saves a set of an exercise of plan A in the training [logId].
    Future<void> saveSet(String logId) async {
      await database
          .into(database.trainingPlans)
          .insertOnConflictUpdate(
            TrainingPlansCompanion.insert(id: 'A', focus: ''),
          );
      await database
          .into(database.planExercises)
          .insertOnConflictUpdate(
            PlanExercisesCompanion.insert(
              id: 'squat',
              planId: 'A',
              position: 0,
              name: 'Przysiad',
              sets: 3,
              reps: '10',
              howTo: '',
              restSeconds: 90,
            ),
          );
      await database
          .into(database.trainingSetsLog)
          .insert(
            TrainingSetsLogCompanion.insert(
              trainingLogId: logId,
              exerciseId: 'squat',
              position: 0,
              weightGrams: 60000,
              reps: 10,
              savedAt: _now,
            ),
          );
    }

    Future<List<TrainingLogRow>> logs() =>
        database.select(database.trainingLogs).get();

    test(
      'is kept beside the trainings of the week, in its week only',
      () async {
        await setDays([_mon, _wed]);

        await change(
          _thisWeek,
          (plan) => plan.withExtraStarted(_thu, _now, newLogId: 'extra'),
        );

        final plan = await read(_thisWeek);
        expect(plan.extras, [
          WeekTraining(
            weekday: _thu,
            status: WeekTrainingStatus.active,
            startedAt: _now,
            logId: 'extra',
            isExtra: true,
          ),
        ]);
        expect(plan.trainings, hasLength(4));
        expect(plan.trainingOn(_mon), isNotNull);
        expect(plan.trainingOn(_wed), isNotNull);
        expect((await logs()).single.isExtra, isTrue);

        final next = await read(_nextWeek);
        expect(next.extras, isEmpty);
        expect(next.trainingOn(_thu), isNull);
        expect(next.trainings, hasLength(4));
      },
    );

    test('is kept in a week never set', () async {
      await change(
        _thisWeek,
        (plan) => plan.withExtraStarted(_thu, _now, newLogId: 'extra'),
      );

      final plan = await read(_thisWeek);
      expect(plan.trainings, WeekPlan.initial(_thisWeek).trainings);
      expect(plan.extras.single.logId, 'extra');
      expect(
        await database.select(database.weeklyTrainingSchedules).get(),
        isEmpty,
      );
    });

    test('set done, then back to the plan, goes with its sets', () async {
      await change(
        _thisWeek,
        (plan) => plan.withExtraStarted(_thu, _now, newLogId: 'extra'),
      );
      await saveSet('extra');

      await change(
        _thisWeek,
        (plan) => plan.withStatus(
          _thu,
          WeekTrainingStatus.done,
          _now,
          newLogId: 'unused',
        ),
      );
      final done = (await read(_thisWeek)).extras.single;
      expect(done.status, WeekTrainingStatus.done);
      expect(done.finishedAt, _now);

      await change(
        _thisWeek,
        (plan) => plan.withStatus(
          _thu,
          WeekTrainingStatus.planned,
          _now,
          newLogId: 'unused',
        ),
      );
      expect((await read(_thisWeek)).extras, isEmpty);
      expect(await logs(), isEmpty);
      expect(await database.select(database.trainingSetsLog).get(), isEmpty);
    });

    test('the nearest overdue training moved to the day starts there, and '
        'the weeks after follow', () async {
      await setDays([_mon, _wed]);

      await change(
        _thisWeek,
        (plan) =>
            plan.withPlannedMovedAndStarted(_thu, _now, newLogId: 'moved'),
      );

      final plan = await read(_thisWeek);
      expect(plan.trainingOn(_wed), isNull);
      expect(plan.trainingOn(_thu)?.status, WeekTrainingStatus.active);
      expect(plan.trainingOn(_thu)?.isExtra, isFalse);
      expect(plan.extras, isEmpty);
      final next = await read(_nextWeek);
      expect([
        for (final training in next.trainings) ?training.weekday,
      ], unorderedEquals([_mon, _thu]));
    });

    test('made a training of the week keeps its sets', () async {
      await setDays([_mon, _fri]);
      await change(
        _thisWeek,
        (plan) => plan.withExtraStarted(_thu, _now, newLogId: 'extra'),
      );
      await saveSet('extra');
      await change(
        _thisWeek,
        (plan) => plan.withStatus(
          _thu,
          WeekTrainingStatus.done,
          _now,
          newLogId: 'unused',
        ),
      );

      await change(
        _thisWeek,
        (plan) => plan.withExtraMadeRegular(from: _fri, extraDay: _thu),
      );

      final plan = await read(_thisWeek);
      expect(plan.extras, isEmpty);
      expect(plan.trainingOn(_fri), isNull);
      final training = plan.trainingOn(_thu)!;
      expect(training.isExtra, isFalse);
      expect(training.status, WeekTrainingStatus.done);
      expect(training.logId, 'extra');
      expect(plan.trainings, hasLength(4));
      expect((await logs()).single.isExtra, isFalse);
      expect(
        await database.select(database.trainingSetsLog).get(),
        hasLength(1),
      );
      final next = await read(_nextWeek);
      expect([
        for (final training in next.trainings) ?training.weekday,
      ], unorderedEquals([_mon, _thu]));
    });
  });
}
