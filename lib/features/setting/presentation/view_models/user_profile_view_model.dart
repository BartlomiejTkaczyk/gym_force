import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/shared/profile/di/user_profile_repository_provider.dart';
import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_profile_view_model.g.dart';

/// The user's profile for the Profile screen, or null while there is none,
/// and its changes. Each change is stored at once.
@riverpod
class UserProfileViewModel extends _$UserProfileViewModel {
  @override
  Stream<UserProfile?> build() =>
      ref.watch(userProfileRepositoryProvider).watch();

  /// Sets the day the user started working on themselves. Shown at once and
  /// stored; if storing fails, the profile goes back to what it was.
  Future<Result<void>> changeStartDate(DateTime date) async {
    final current = state.value;
    // Nothing to change without a profile.
    if (current == null) return const Ok(null);

    final day = DateTime(date.year, date.month, date.day);
    state = AsyncData(current.copyWith(startDate: day));
    final result = await ref
        .read(userProfileRepositoryProvider)
        .changeStartDate(day);
    if (result is Err<void> && ref.mounted) state = AsyncData(current);
    return result;
  }
}
