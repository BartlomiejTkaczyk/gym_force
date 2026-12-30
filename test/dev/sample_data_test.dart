import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/dev/sample_data.dart';
import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';
import 'package:gym_force/features/training/infrastructure/repositories/drift_week_plan_repository.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/preferences/preference_keys.dart';
import 'package:gym_force/shared/preferences/shared_preferences_provider.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late AppDatabase database;

  setUp(() => database = AppDatabase(NativeDatabase.memory()));
  tearDown(() => database.close());

  test(
    'web demo skips a seeded database but handles reset and upgrade',
    () async {
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.withData({});
      final prefs = await openSharedPreferences();
      await prepareWebDemo(database, prefs);
      expect(await database.select(database.nights).get(), isNotEmpty);

      // Keep an intentional deletion on subsequent visits.
      await database.delete(database.nights).go();
      await prepareWebDemo(database, prefs);
      expect(await database.select(database.nights).get(), isEmpty);

      await prefs.setInt(PreferenceKeys.demoDataVersion, 0);
      await prepareWebDemo(database, prefs);
      expect(await database.select(database.nights).get(), isNotEmpty);

      await database.close();
      database = AppDatabase(NativeDatabase.memory());
      await prepareWebDemo(database, prefs);
      expect(await database.select(database.nights).get(), isNotEmpty);
    },
  );

  /// How many rows each table of Jedzenie holds.
  Future<List<int>> foodRows() async => [
    (await database.select(database.supplements).get()).length,
    (await database.select(database.supplementIntakes).get()).length,
    (await database.select(database.waterIntakes).get()).length,
    (await database.select(database.nutritionIntakes).get()).length,
  ];

  test('fills Jedzenie from a week ago up to today', () async {
    await writeSampleData(database);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = [
      for (var daysAgo = 7; daysAgo >= 0; daysAgo--)
        DateTime(today.year, today.month, today.day - daysAgo),
    ];
    final water = await database.select(database.waterIntakes).get();
    final nutrition = await database.select(database.nutritionIntakes).get();

    expect(await database.select(database.supplements).get(), hasLength(4));
    expect(await database.select(database.supplementIntakes).get(), isNotEmpty);
    expect(water.map((row) => row.intakeDate), unorderedEquals(days));
    expect(nutrition.map((row) => row.intakeDate), unorderedEquals(days));
  });

  test('a second run changes nothing', () async {
    await writeSampleData(database);
    final before = await foodRows();

    await writeSampleData(database);

    expect(await foodRows(), before);
  });

  test("keeps the user's own supplements and marks none taken", () async {
    await database
        .into(database.supplements)
        .insert(
          SupplementsCompanion.insert(
            id: 'own',
            name: 'Cynk',
            dose: '1 tabletka',
            shape: 'tablet',
            color: 'green',
            position: 0,
          ),
        );

    await writeSampleData(database);

    final supplements = await database.select(database.supplements).get();
    expect(supplements.map((row) => row.id), ['own']);
    expect(await database.select(database.supplementIntakes).get(), isEmpty);
  });

  test('puts the sample trainings on Monday, Wednesday and Friday', () async {
    await writeSampleData(database);

    final now = DateTime.now();
    final thisWeek = WeekPlan.startOf(DateTime(now.year, now.month, now.day));
    final repository = DriftWeekPlanRepository(database);
    const days = [DateTime.monday, DateTime.wednesday, DateTime.friday];
    for (final weeksBefore in [2, 1]) {
      final start = DateTime(
        thisWeek.year,
        thisWeek.month,
        thisWeek.day - 7 * weeksBefore,
      );
      final plan = await repository.watchWeek(start).first;
      expect([
        for (final weekday in days) plan.trainingOn(weekday)?.status,
      ], List.filled(3, WeekTrainingStatus.done));
    }
    final plan = await repository.watchWeek(thisWeek).first;
    expect([
      for (final training in plan.trainings) training.weekday,
    ], unorderedEquals([...days, null]));
  });

  test('keeps the training days the user set', () async {
    final start = DateTime(2026, 1, 5);
    await database
        .into(database.weeklyTrainingSchedules)
        .insert(
          WeeklyTrainingSchedulesCompanion.insert(
            weekStartDate: start,
            trainingCount: 2,
          ),
        );

    await writeSampleData(database);

    final weeks = await database.select(database.weeklyTrainingSchedules).get();
    expect(weeks.map((week) => week.weekStartDate), [start]);
    expect(
      await database.select(database.scheduledTrainingDays).get(),
      isEmpty,
    );
  });
}
