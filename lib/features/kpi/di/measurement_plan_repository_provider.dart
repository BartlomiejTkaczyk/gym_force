import 'package:health_force_mockup/features/kpi/domain/repositories/measurement_plan_repository.dart';
import 'package:health_force_mockup/features/kpi/infrastructure/repositories/drift_measurement_plan_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'measurement_plan_repository_provider.g.dart';

/// Where the measurement plan is read from the KPI settings.
@Riverpod(keepAlive: true)
MeasurementPlanRepository measurementPlanRepository(Ref ref) =>
    DriftMeasurementPlanRepository(ref.watch(appDatabaseProvider));
