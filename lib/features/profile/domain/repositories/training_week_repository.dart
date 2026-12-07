import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/profile/domain/entities/training_week.dart';

/// Access to the training plans of the weeks.
abstract interface class TrainingWeekRepository {
  /// The plan of the week starting on [start], now and after every change.
  ///
  /// A week that was never set follows the latest week set before it, or
  /// [TrainingWeek.initial] when there is none.
  Stream<TrainingWeek> watch(DateTime start);

  /// Stores [week] as the plan of its week.
  Future<Result<void>> save(TrainingWeek week);
}
