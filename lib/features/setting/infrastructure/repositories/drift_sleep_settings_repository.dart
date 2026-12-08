import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/sleep_settings.dart';
import 'package:health_force_mockup/features/setting/domain/repositories/sleep_settings_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/mappers/sleep_settings_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Keeps the sleep settings in the local database.
class DriftSleepSettingsRepository implements SleepSettingsRepository {
  const DriftSleepSettingsRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<SleepSettings> watch() => _database
      .select(_database.sleepSettings)
      .watchSingleOrNull()
      .map((row) => row?.toDomain() ?? SleepSettings.initial)
      .mapDriftErrors();

  @override
  Future<Result<void>> update(SleepSettings settings) => runDrift(
    () => _database
        .into(_database.sleepSettings)
        .insertOnConflictUpdate(settings.toRow(updatedAt: DateTime.now())),
  );
}
