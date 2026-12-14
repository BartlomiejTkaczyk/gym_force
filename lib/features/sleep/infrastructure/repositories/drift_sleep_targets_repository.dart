import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/features/sleep/domain/repositories/sleep_targets_repository.dart';
import 'package:gym_force/features/sleep/infrastructure/mappers/sleep_settings_row_mapper.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/drift_errors.dart';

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
