import 'package:gym_force/features/setting/domain/repositories/sleep_settings_repository.dart';
import 'package:gym_force/features/setting/infrastructure/repositories/drift_sleep_settings_repository.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_settings_repository_provider.g.dart';

/// Where the sleep settings are kept.
@Riverpod(keepAlive: true)
SleepSettingsRepository sleepSettingsRepository(Ref ref) =>
    DriftSleepSettingsRepository(ref.watch(appDatabaseProvider));
