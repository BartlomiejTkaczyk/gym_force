import 'package:health_force_mockup/features/setting/domain/repositories/training_week_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/repositories/drift_training_week_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_week_repository_provider.g.dart';

/// Where the training plans of the weeks are kept.
@Riverpod(keepAlive: true)
TrainingWeekRepository trainingWeekRepository(Ref ref) =>
    DriftTrainingWeekRepository(ref.watch(appDatabaseProvider));
