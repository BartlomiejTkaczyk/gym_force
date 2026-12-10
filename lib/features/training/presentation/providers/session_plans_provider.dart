import 'package:health_force_mockup/features/training/di/training_session_repository_provider.dart';
import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_plans_provider.g.dart';

/// The plans A and B to choose from for the training on [today], each with
/// the day it was last done before.
@riverpod
Stream<List<SessionPlan>> sessionPlans(Ref ref, DateTime today) =>
    ref.watch(trainingSessionRepositoryProvider).watchPlans(today);
