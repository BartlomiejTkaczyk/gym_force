import 'package:health_force_mockup/features/sleep/domain/entities/sleep_targets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_targets_provider.g.dart';

/// The sleep goal and the usual time to fall asleep.
///
/// Fake for now: the defaults of the sleep settings, 8 h and 15 min, until
/// the Area reads the settings from the database.
@riverpod
SleepTargets sleepTargets(Ref ref) =>
    const SleepTargets(goalMinutes: 480, latencyMinutes: 15);
