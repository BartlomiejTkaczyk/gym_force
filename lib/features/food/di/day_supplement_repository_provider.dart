import 'package:gym_force/features/food/domain/repositories/day_supplement_repository.dart';
import 'package:gym_force/features/food/infrastructure/repositories/drift_day_supplement_repository.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_supplement_repository_provider.g.dart';

/// Where the supplements of a day are read and their intakes kept.
@Riverpod(keepAlive: true)
DaySupplementRepository daySupplementRepository(Ref ref) =>
    DriftDaySupplementRepository(ref.watch(appDatabaseProvider));
