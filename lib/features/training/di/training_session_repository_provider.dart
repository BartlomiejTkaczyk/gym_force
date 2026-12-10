import 'package:health_force_mockup/features/training/domain/repositories/training_session_repository.dart';
import 'package:health_force_mockup/features/training/infrastructure/repositories/drift_training_session_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_session_repository_provider.g.dart';

/// Where what is done in the trainings is read and kept.
@Riverpod(keepAlive: true)
TrainingSessionRepository trainingSessionRepository(Ref ref) =>
    DriftTrainingSessionRepository(ref.watch(appDatabaseProvider));
