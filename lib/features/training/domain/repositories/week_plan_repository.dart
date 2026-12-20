import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/entities/week_plan.dart';

/// The trainings of the weeks: on which days they are and what became of
/// them.
abstract interface class WeekPlanRepository {
  /// The trainings of the week starting on [start], extra ones too, now
  /// and after every change.
  ///
  /// A week whose days were never set follows the latest week set before
  /// it, or [WeekPlan.initial] when there is none.
  Stream<WeekPlan> watchWeek(DateTime start);

  /// Stores what changed from [previous] to [plan]: the days of the
  /// trainings as the plan of the week, when they changed, and each
  /// training set to something else, put on another day or back in the
  /// plan. An extra training is stored without a day in the plan: started,
  /// set done, taken away, or made a training of the week. The rest of the week stays as stored, so a change made to it
  /// meanwhile is kept.
  ///
  /// Gives a conflict, and stores nothing, when a day would hold two
  /// trainings with something done in them: [previous] was read before
  /// that day changed.
  Future<Result<void>> save(WeekPlan plan, {required WeekPlan previous});
}
