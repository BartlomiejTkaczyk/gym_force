import 'package:health_force_mockup/shared/profile/di/user_profile_repository_provider.dart';
import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_profile_provider.g.dart';

/// The user's profile for the header of Home, or null while there is none.
/// Follows every change.
@riverpod
Stream<UserProfile?> userProfile(Ref ref) =>
    ref.watch(userProfileRepositoryProvider).watch();
