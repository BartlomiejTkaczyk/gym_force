import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/home/presentation/providers/user_profile_provider.dart';
import 'package:health_force_mockup/features/home/presentation/screens/layouts/home/home_layout.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/day_areas/day_areas_provider.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Home: the Pebbles of all Areas and the Tiles of the selected one.
///
/// [selectedAreaId] comes from the route. [onAreaSelected] changes the route
/// without leaving the screen; null clears the selection. [onProfileOpened]
/// opens Profile.
class HomeScreen extends HookConsumerWidget {
  const HomeScreen({
    super.key,
    required this.selectedAreaId,
    required this.onAreaSelected,
    required this.onProfileOpened,
  });

  final String? selectedAreaId;
  final ValueChanged<String?> onAreaSelected;
  final VoidCallback onProfileOpened;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final areas = ref.watch(dayAreasProvider);
    final today = ref.watch(todayProvider);
    final profile = ref.watch(userProfileProvider);
    // Null follows today, also when the day changes.
    final pickedDate = useState<DateTime?>(null);

    // A new day starts on today.
    useEffect(() {
      pickedDate.value = null;
      return null;
    }, [today]);
    // Tiles are always today's, so opening an Area brings today back.
    useEffect(() {
      if (selectedAreaId != null) pickedDate.value = null;
      return null;
    }, [selectedAreaId]);

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: HomeLayout(
        // A profile that was read once stays on screen if reading it again
        // fails.
        profile: profile.value,
        profileMissing:
            profile.value == null && (profile.hasValue || profile.hasError),
        onProfileOpened: onProfileOpened,
        today: today,
        selectedDate: pickedDate.value ?? today,
        // The selected Area stays: an earlier day hides its Tiles, and they
        // come back with today.
        onDateSelected: (date) =>
            pickedDate.value = DateUtils.isSameDay(date, today) ? null : date,
        areas: areas,
        selectedAreaId: selectedAreaId,
        onAreaSelected: onAreaSelected,
      ),
    );
  }
}
