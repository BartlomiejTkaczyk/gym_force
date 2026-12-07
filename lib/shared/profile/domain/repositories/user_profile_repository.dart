import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';

/// Access to the user's profile.
abstract interface class UserProfileRepository {
  /// The profile now and after every change.
  Stream<UserProfile> watch();
}
