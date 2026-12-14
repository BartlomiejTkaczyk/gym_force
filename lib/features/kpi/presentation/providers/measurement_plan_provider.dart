import 'package:gym_force/features/kpi/di/measurement_plan_repository_provider.dart';
import 'package:gym_force/features/kpi/domain/entities/measurement_plan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'measurement_plan_provider.g.dart';

/// What the KPI settings say about when to measure, now and after every
/// change.
@riverpod
Stream<MeasurementPlan> measurementPlan(Ref ref) =>
    ref.watch(measurementPlanRepositoryProvider).watch();
