import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_nutrition.dart';
import 'package:health_force_mockup/features/food/domain/entities/nutrition_amounts.dart';
import 'package:health_force_mockup/features/food/domain/repositories/day_nutrition_repository.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Reads the calorie and macro goals from the food settings and keeps what
/// was eaten in the local database.
class DriftDayNutritionRepository implements DayNutritionRepository {
  const DriftDayNutritionRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<DayNutrition> watchDay(DateTime date) {
    final settings = _database.foodSettings;
    final intakes = _database.nutritionIntakes;
    final day = const CalendarDateConverter().toSql(date);

    // Both rows may be missing: no settings yet, nothing eaten yet. The
    // single row of `SELECT 1` keeps one result row either way.
    return _database
        .customSelect(
          'SELECT '
          's.${settings.caloriesKcal.name} AS goal_kcal, '
          's.${settings.proteinGrams.name} AS goal_protein, '
          's.${settings.carbsGrams.name} AS goal_carbs, '
          's.${settings.fatGrams.name} AS goal_fat, '
          'i.${intakes.caloriesKcal.name} AS eaten_kcal, '
          'i.${intakes.proteinGrams.name} AS eaten_protein, '
          'i.${intakes.carbsGrams.name} AS eaten_carbs, '
          'i.${intakes.fatGrams.name} AS eaten_fat '
          'FROM (SELECT 1) '
          'LEFT JOIN ${settings.actualTableName} AS s ON 1 '
          'LEFT JOIN ${intakes.actualTableName} AS i '
          'ON i.${intakes.intakeDate.name} = ?',
          variables: [Variable.withString(day)],
          readsFrom: {settings, intakes},
        )
        .watchSingle()
        .map(
          (row) => DayNutrition(
            eaten: _amountsIn(row, 'eaten') ?? NutritionAmounts.none,
            goal: _amountsIn(row, 'goal') ?? DayNutrition.initialGoal,
          ),
        )
        .mapDriftErrors();
  }

  @override
  Future<Result<void>> setEaten(DateTime date, NutritionAmounts eaten) =>
      runDrift(
        () => _database
            .into(_database.nutritionIntakes)
            .insertOnConflictUpdate(
              NutritionIntakesCompanion.insert(
                intakeDate: date,
                caloriesKcal: eaten.caloriesKcal,
                proteinGrams: eaten.proteinGrams,
                carbsGrams: eaten.carbsGrams,
                fatGrams: eaten.fatGrams,
                updatedAt: Value(DateTime.now()),
              ),
            ),
      );

  /// The amounts in the columns named [prefix]`_…`; null when the row they
  /// come from is missing.
  static NutritionAmounts? _amountsIn(QueryRow row, String prefix) {
    final kcal = row.readNullable<int>('${prefix}_kcal');
    if (kcal == null) return null;
    return NutritionAmounts(
      caloriesKcal: kcal,
      proteinGrams: row.read<int>('${prefix}_protein'),
      carbsGrams: row.read<int>('${prefix}_carbs'),
      fatGrams: row.read<int>('${prefix}_fat'),
    );
  }
}
