import 'package:gym_force/features/sleep/domain/repositories/night_repository.dart';
import 'package:gym_force/features/sleep/infrastructure/repositories/drift_night_repository.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'night_repository_provider.g.dart';

/// Where the user's nights are read and kept.
@Riverpod(keepAlive: true)
NightRepository nightRepository(Ref ref) =>
    DriftNightRepository(ref.watch(appDatabaseProvider));
