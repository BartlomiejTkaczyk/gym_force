import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:gym_force/shared/profile/domain/repositories/user_profile_repository.dart';
import 'package:gym_force/shared/profile/infrastructure/repositories/drift_user_profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_profile_repository_provider.g.dart';

/// Where the user's profile is kept.
@Riverpod(keepAlive: true)
UserProfileRepository userProfileRepository(Ref ref) =>
    DriftUserProfileRepository(ref.watch(appDatabaseProvider));
