import 'package:drift/drift.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/food/domain/entities/day_water.dart';
import 'package:gym_force/features/food/domain/repositories/day_water_repository.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/converters/calendar_date_converter.dart';
import 'package:gym_force/shared/database/drift_errors.dart';

/// Reads the water goal from the food settings and keeps the water drunk in
/// the local database.
class DriftDayWaterRepository implements DayWaterRepository {
  const DriftDayWaterRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<DayWater> watchDay(DateTime date) {
    final settings = _database.foodSettings;
    final intakes = _database.waterIntakes;
    final day = const CalendarDateConverter().toSql(date);

    // Both rows may be missing: no settings yet, nothing drunk yet.
    return _database
        .customSelect(
          'SELECT '
          '(SELECT ${settings.waterGlasses.name} FROM ${settings.actualTableName}) '
          'AS goal_glasses, '
          '(SELECT ${settings.glassMl.name} FROM ${settings.actualTableName}) '
          'AS glass_ml, '
          '(SELECT ${intakes.drunkMl.name} FROM ${intakes.actualTableName} '
          'WHERE ${intakes.intakeDate.name} = ?) AS drunk_ml',
          variables: [Variable.withString(day)],
          readsFrom: {settings, intakes},
        )
        .watchSingle()
        .map(
          (row) => DayWater(
            drunkMl: row.readNullable<int>('drunk_ml') ?? 0,
            goalGlasses:
                row.readNullable<int>('goal_glasses') ??
                DayWater.initialGoalGlasses,
            glassMl:
                row.readNullable<int>('glass_ml') ?? DayWater.initialGlassMl,
          ),
        )
        .mapDriftErrors();
  }

  @override
  Future<Result<void>> setDrunk(DateTime date, int ml) => runDrift(
    () => _database
        .into(_database.waterIntakes)
        .insertOnConflictUpdate(
          WaterIntakesCompanion.insert(
            intakeDate: date,
            drunkMl: ml,
            updatedAt: Value(DateTime.now()),
          ),
        ),
  );
}
