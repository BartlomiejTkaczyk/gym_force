import 'package:health_force_mockup/features/kpi/domain/entities/training_history.dart';

/// The trainings behind the user, as the KPI Area reads them.
abstract interface class TrainingHistoryRepository {
  /// Every training done or missed with its saved sets, now and after every
  /// change.
  Stream<TrainingHistory> watch();
}
