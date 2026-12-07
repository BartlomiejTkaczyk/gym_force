import 'package:health_force_mockup/features/profile/domain/repositories/food_settings_repository.dart';
import 'package:health_force_mockup/features/profile/infrastructure/repositories/drift_food_settings_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_settings_repository_provider.g.dart';

/// Where the food settings are kept.
@Riverpod(keepAlive: true)
FoodSettingsRepository foodSettingsRepository(Ref ref) =>
    DriftFoodSettingsRepository(ref.watch(appDatabaseProvider));
