import 'package:gym_force/features/food/domain/repositories/day_water_repository.dart';
import 'package:gym_force/features/food/infrastructure/repositories/drift_day_water_repository.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_water_repository_provider.g.dart';

/// Where the water of a day is read and kept.
@Riverpod(keepAlive: true)
DayWaterRepository dayWaterRepository(Ref ref) =>
    DriftDayWaterRepository(ref.watch(appDatabaseProvider));
