import 'package:health_force_mockup/features/setting/domain/repositories/supplement_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/repositories/drift_supplement_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'supplement_repository_provider.g.dart';

/// Where the supplements are kept.
@Riverpod(keepAlive: true)
SupplementRepository supplementRepository(Ref ref) =>
    DriftSupplementRepository(ref.watch(appDatabaseProvider));
