import 'package:gym_force/features/kpi/domain/repositories/measurement_plan_repository.dart';
import 'package:gym_force/features/kpi/infrastructure/repositories/drift_measurement_plan_repository.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'measurement_plan_repository_provider.g.dart';

/// Where the measurement plan is read from the KPI settings.
@Riverpod(keepAlive: true)
MeasurementPlanRepository measurementPlanRepository(Ref ref) =>
    DriftMeasurementPlanRepository(ref.watch(appDatabaseProvider));
