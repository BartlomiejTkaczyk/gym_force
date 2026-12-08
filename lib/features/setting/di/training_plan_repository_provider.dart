import 'package:health_force_mockup/features/setting/domain/repositories/training_plan_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/repositories/drift_training_plan_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_plan_repository_provider.g.dart';

/// Where the training plans A and B are kept.
@Riverpod(keepAlive: true)
TrainingPlanRepository trainingPlanRepository(Ref ref) =>
    DriftTrainingPlanRepository(ref.watch(appDatabaseProvider));
