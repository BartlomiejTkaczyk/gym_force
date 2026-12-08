import 'package:health_force_mockup/features/sleep/domain/entities/sleep_targets.dart';
import 'package:health_force_mockup/features/sleep/domain/repositories/sleep_targets_repository.dart';
import 'package:health_force_mockup/features/sleep/infrastructure/mappers/sleep_settings_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Reads the targets from the sleep settings in the local database.
class DriftSleepTargetsRepository implements SleepTargetsRepository {
  const DriftSleepTargetsRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<SleepTargets> watch() => _database
      .select(_database.sleepSettings)
      .watchSingleOrNull()
      .map((row) => row?.toDomain() ?? SleepTargets.initial)
      .mapDriftErrors();
}
