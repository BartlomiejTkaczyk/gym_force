import 'package:health_force_mockup/shared/profile/domain/repositories/user_profile_repository.dart';
import 'package:health_force_mockup/shared/profile/infrastructure/repositories/in_memory_user_profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_profile_repository_provider.g.dart';

/// Where the user's profile is kept.
@Riverpod(keepAlive: true)
UserProfileRepository userProfileRepository(Ref ref) =>
    const InMemoryUserProfileRepository();
