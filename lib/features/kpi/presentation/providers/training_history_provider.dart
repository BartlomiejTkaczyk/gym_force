import 'package:health_force_mockup/features/kpi/di/training_history_repository_provider.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/training_history.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_history_provider.g.dart';

/// The trainings behind the user, now and after every change.
@riverpod
Stream<TrainingHistory> trainingHistory(Ref ref) =>
    ref.watch(trainingHistoryRepositoryProvider).watch();
