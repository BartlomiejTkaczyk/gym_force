import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';

/// Access to the user's profile.
abstract interface class UserProfileRepository {
  /// The profile now and after every change; null while there is none.
  Stream<UserProfile?> watch();

  /// Stores [date] as the day the user started working on themselves.
  /// Without a profile nothing is stored.
  Future<Result<void>> changeStartDate(DateTime date);
}
