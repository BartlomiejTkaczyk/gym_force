import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/food_settings.dart';
import 'package:health_force_mockup/features/setting/domain/repositories/food_settings_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/mappers/food_settings_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Keeps the food settings in the local database.
class DriftFoodSettingsRepository implements FoodSettingsRepository {
  const DriftFoodSettingsRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<FoodSettings> watch() => _database
      .select(_database.foodSettings)
      .watchSingleOrNull()
      .map((row) => row?.toDomain() ?? FoodSettings.initial)
      .mapDriftErrors();

  @override
  Future<Result<void>> update(FoodSettings settings) => runDrift(
    () => _database
        .into(_database.foodSettings)
        .insertOnConflictUpdate(settings.toRow(updatedAt: DateTime.now())),
  );
}
