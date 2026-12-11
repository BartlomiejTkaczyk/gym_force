import 'package:health_force_mockup/features/kpi/domain/repositories/progress_photo_repository.dart';
import 'package:health_force_mockup/features/kpi/infrastructure/repositories/drift_progress_photo_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'progress_photo_repository_provider.g.dart';

/// Where the body photos are kept.
@Riverpod(keepAlive: true)
ProgressPhotoRepository progressPhotoRepository(Ref ref) =>
    DriftProgressPhotoRepository(ref.watch(appDatabaseProvider));
