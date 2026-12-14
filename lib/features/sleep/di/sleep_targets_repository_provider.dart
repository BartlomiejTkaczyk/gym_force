import 'package:gym_force/features/sleep/domain/repositories/sleep_targets_repository.dart';
import 'package:gym_force/features/sleep/infrastructure/repositories/drift_sleep_targets_repository.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_targets_repository_provider.g.dart';

/// Where the sleep goal and the usual time to fall asleep are read.
@Riverpod(keepAlive: true)
SleepTargetsRepository sleepTargetsRepository(Ref ref) =>
    DriftSleepTargetsRepository(ref.watch(appDatabaseProvider));
