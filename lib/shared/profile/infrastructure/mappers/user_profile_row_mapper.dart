import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';

/// Turns a stored profile into the domain model.
extension UserProfileRowMapper on UserProfileRow {
  UserProfile toDomain() => UserProfile(
    firstName: firstName,
    lastName: lastName,
    startDate: startDate,
  );
}
