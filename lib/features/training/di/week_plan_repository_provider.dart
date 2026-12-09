import 'package:health_force_mockup/features/training/domain/repositories/week_plan_repository.dart';
import 'package:health_force_mockup/features/training/infrastructure/repositories/drift_week_plan_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'week_plan_repository_provider.g.dart';

/// Where the trainings of the weeks are read and kept.
@Riverpod(keepAlive: true)
WeekPlanRepository weekPlanRepository(Ref ref) =>
    DriftWeekPlanRepository(ref.watch(appDatabaseProvider));
