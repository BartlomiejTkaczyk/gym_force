import 'package:health_force_mockup/features/sleep/di/sleep_targets_repository_provider.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/sleep_targets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_targets_provider.g.dart';

/// The sleep goal and the usual time to fall asleep, from the sleep settings.
@riverpod
Stream<SleepTargets> sleepTargets(Ref ref) =>
    ref.watch(sleepTargetsRepositoryProvider).watch();
