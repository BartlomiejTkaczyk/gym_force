import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';

/// The trainings of the weeks: on which days they are and what became of
/// them.
abstract interface class WeekPlanRepository {
  /// The trainings of the week starting on [start], now and after every
  /// change.
  ///
  /// A week whose days were never set follows the latest week set before
  /// it, or [WeekPlan.initial] when there is none.
  Stream<WeekPlan> watchWeek(DateTime start);

  /// Stores [plan] as it is: the days of its trainings as the plan of its
  /// week, and what each training is set to.
  Future<Result<void>> save(WeekPlan plan);
}
