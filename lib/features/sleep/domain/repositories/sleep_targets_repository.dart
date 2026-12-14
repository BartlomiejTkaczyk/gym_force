import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';

/// The sleep goal and the usual time to fall asleep, from the sleep settings.
abstract interface class SleepTargetsRepository {
  /// The targets, now and after every change of the settings.
  Stream<SleepTargets> watch();
}
