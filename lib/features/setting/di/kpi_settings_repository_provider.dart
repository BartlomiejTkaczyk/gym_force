import 'package:health_force_mockup/features/setting/domain/repositories/kpi_settings_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/repositories/drift_kpi_settings_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'kpi_settings_repository_provider.g.dart';

/// Where the KPI settings are kept.
@Riverpod(keepAlive: true)
KpiSettingsRepository kpiSettingsRepository(Ref ref) =>
    DriftKpiSettingsRepository(ref.watch(appDatabaseProvider));
