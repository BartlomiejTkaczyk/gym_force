import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/home/presentation/providers/user_profile_provider.dart';
import 'package:health_force_mockup/features/home/presentation/screens/layouts/home/home_layout.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/day_goals.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/day_areas/day_areas_provider.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Home: the week, the Tiles of the selected Area and the bar of the Pebbles
/// of all Areas.
///
/// [selectedAreaId] comes from the route; with none, the first Area is
/// selected. [onAreaSelected] changes the route without leaving the screen.
/// [onProfileOpened] opens Profile. [goalsOf] gives the goals drawn around
/// each day of the week.
class HomeScreen extends HookConsumerWidget {
  const HomeScreen({
    super.key,
    required this.selectedAreaId,
    required this.onAreaSelected,
    required this.onProfileOpened,
    required this.goalsOf,
  });

  final String? selectedAreaId;
  final ValueChanged<String> onAreaSelected;
  final VoidCallback onProfileOpened;
  final DayGoalsOf goalsOf;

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
        // The selected Area stays: on an earlier day it shows how that day
        // ended, and its Tiles come back with today.
        onDateSelected: (date) =>
            pickedDate.value = DateUtils.isSameDay(date, today) ? null : date,
        goalsOf: goalsOf,
        areas: areas,
        selectedArea:
            areas.where((area) => area.id == selectedAreaId).firstOrNull ??
            areas.firstOrNull,
        onAreaSelected: onAreaSelected,
      ),
    );
  }
}
