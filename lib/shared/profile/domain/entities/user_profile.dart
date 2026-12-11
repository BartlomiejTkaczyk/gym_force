import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';

/// Who uses the app.
@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String firstName,
    required String lastName,

    /// The day the user started working on themselves, at midnight; null
    /// until it is set.
    DateTime? startDate,
  }) = _UserProfile;

  const UserProfile._();

  /// The first letters of the first and last name, e.g. "OK".
  String get initials => [firstName, lastName]
      .map((name) => name.trim())
      .where((name) => name.isNotEmpty)
      .map((name) => String.fromCharCode(name.runes.first))
      .join()
      .toUpperCase();

  /// Whether [day] comes before [startDate]. Such a day is not rated: there
  /// was nothing to do on it.
  bool isBeforeStart(DateTime day) {
    final start = startDate;
    return start != null && day.isBefore(start);
  }
}
