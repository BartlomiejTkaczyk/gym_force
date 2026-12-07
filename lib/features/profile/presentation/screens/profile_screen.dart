import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/features/profile/presentation/providers/user_profile_provider.dart';
import 'package:health_force_mockup/features/profile/presentation/screens/layouts/profile/profile_layout.dart';
import 'package:health_force_mockup/features/profile/presentation/screens/widgets/food_settings_summary.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

export 'package:health_force_mockup/features/profile/presentation/screens/layouts/profile/profile_layout.dart'
    show ProfileLink;

/// Profile: who the user is and the way to the settings of each Area and to
/// the training plans.
///
/// The settings belong to the Areas, so whoever opens Profile gives their
/// rows as [ProfileLink]s. [onFoodSettingsOpened] opens the food settings and
/// [onBack] leaves the screen.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({
    super.key,
    this.sleepSettings,
    required this.onFoodSettingsOpened,
    required this.onBack,
  });

  final ProfileLink? sleepSettings;
  final VoidCallback onFoodSettingsOpened;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);
    // A profile that was read once stays on screen if reading it again fails.
    final known = profile.value;

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: ProfileLayout(
        profile: known,
        profileMissing: known == null && (profile.hasValue || profile.hasError),
        sleepSettings: sleepSettings,
        foodSettings: (
          summary: const FoodSettingsSummary(),
          onOpened: onFoodSettingsOpened,
        ),
        onBack: onBack,
      ),
    );
  }
}
