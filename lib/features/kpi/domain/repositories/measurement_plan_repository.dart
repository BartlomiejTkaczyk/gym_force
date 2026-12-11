import 'package:health_force_mockup/features/kpi/domain/entities/measurement_plan.dart';

/// What the KPI settings say about when to measure.
abstract interface class MeasurementPlanRepository {
  /// The plan now and after every change of the settings;
  /// [MeasurementPlan.initial] until the first change.
  Stream<MeasurementPlan> watch();
}
