import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/kpi_settings.dart';
import 'package:health_force_mockup/features/setting/domain/repositories/kpi_settings_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/mappers/kpi_settings_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Keeps the KPI settings in the local database.
class DriftKpiSettingsRepository implements KpiSettingsRepository {
  const DriftKpiSettingsRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<KpiSettings> watch() => _database
      .select(_database.kpiSettings)
      .watchSingleOrNull()
      .map((row) => row?.toDomain() ?? KpiSettings.initial)
      .mapDriftErrors();

  @override
  Future<Result<void>> update(KpiSettings settings) => runDrift(
    () => _database
        .into(_database.kpiSettings)
        .insertOnConflictUpdate(settings.toRow(updatedAt: DateTime.now())),
  );
}
