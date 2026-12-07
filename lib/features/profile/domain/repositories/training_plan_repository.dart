import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/profile/domain/entities/training_plan.dart';

/// Access to the training plans A and B.
abstract interface class TrainingPlanRepository {
  /// The plan [id], now and after every change; [TrainingPlan.empty] until
  /// something is set in it.
  Stream<TrainingPlan> watch(TrainingPlanId id);

  /// Stores [plan] as it is: its exercises in their order. An exercise no
  /// longer in the plan is removed.
  Future<Result<void>> save(TrainingPlan plan);
}
