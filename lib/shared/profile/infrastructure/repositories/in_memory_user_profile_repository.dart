import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';
import 'package:health_force_mockup/shared/profile/domain/repositories/user_profile_repository.dart';

/// Keeps the profile in memory. Until the profile is stored, it holds a sample
/// one.
class InMemoryUserProfileRepository implements UserProfileRepository {
  const InMemoryUserProfileRepository({this.profile = _sampleProfile});

  static const _sampleProfile = UserProfile(
    firstName: 'Bartłomiej',
    lastName: 'Tkaczyk',
  );

  final UserProfile profile;

  @override
  Stream<UserProfile> watch() => Stream.value(profile);
}
