import 'package:health_force_mockup/features/kpi/domain/repositories/training_history_repository.dart';
import 'package:health_force_mockup/features/kpi/infrastructure/repositories/drift_training_history_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_history_repository_provider.g.dart';

/// Where the KPI Area reads the trainings behind the user.
@Riverpod(keepAlive: true)
TrainingHistoryRepository trainingHistoryRepository(Ref ref) =>
    DriftTrainingHistoryRepository(ref.watch(appDatabaseProvider));
