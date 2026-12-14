import 'package:gym_force/features/training/domain/repositories/training_session_repository.dart';
import 'package:gym_force/features/training/infrastructure/repositories/drift_training_session_repository.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_session_repository_provider.g.dart';

/// Where what is done in the trainings is read and kept.
@Riverpod(keepAlive: true)
TrainingSessionRepository trainingSessionRepository(Ref ref) =>
    DriftTrainingSessionRepository(ref.watch(appDatabaseProvider));
