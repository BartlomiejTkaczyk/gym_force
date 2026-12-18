import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/infrastructure/repositories/drift_week_plan_repository.dart';
import 'package:gym_force/shared/database/app_database.dart';

final _weekBefore = DateTime(2026, 12, 7);
final _thisWeek = DateTime(2026, 12, 14);
final _nextWeek = DateTime(2026, 12, 21);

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
}
