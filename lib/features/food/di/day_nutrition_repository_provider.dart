import 'package:health_force_mockup/features/food/domain/repositories/day_nutrition_repository.dart';
import 'package:health_force_mockup/features/food/infrastructure/repositories/drift_day_nutrition_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_nutrition_repository_provider.g.dart';

/// Where the calories and macros of a day are read and kept.
@Riverpod(keepAlive: true)
DayNutritionRepository dayNutritionRepository(Ref ref) =>
    DriftDayNutritionRepository(ref.watch(appDatabaseProvider));
