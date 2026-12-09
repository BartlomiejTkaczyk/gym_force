import 'package:health_force_mockup/features/home/presentation/screens/widgets/area_tiles.dart';
import 'package:health_force_mockup/shared/ui/app_background.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/home_header.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/week_strip.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of Home: the header, the week, the Pebbles of all Areas
/// and, under them, the Tiles of the selected one.
///
/// A day before [today] is over: its Pebbles are frozen and there is nothing
/// to open. A day before the user's start was not rated: its Pebbles show
/// that there was nothing to do.
class HomeLayout extends StatelessWidget {
  const HomeLayout({
    super.key,
    required this.profile,
    this.profileMissing = false,
    required this.onProfileOpened,
    required this.today,
    required this.selectedDate,
    required this.onDateSelected,
    required this.areas,
    required this.selectedAreaId,
    required this.onAreaSelected,
  });

  /// Null while the profile is being read or when there is none.
  final UserProfile? profile;
  final bool profileMissing;
  final VoidCallback onProfileOpened;

  final DateTime today;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  final List<DayArea> areas;
  final String? selectedAreaId;

  /// Called with the id of the Area to select, or null to clear the selection.
  final ValueChanged<String?> onAreaSelected;

  @override
  Widget build(BuildContext context) {
    final isToday = DateUtils.isSameDay(selectedDate, today);
    final selectedArea = isToday
        ? areas.where((area) => area.id == selectedAreaId).firstOrNull
        : null;

    // Fills the screen even when the content is shorter, so the background
    // reaches the bottom.
    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HomeHeader(
                  profile: profile,
                  missing: profileMissing,
                  onProfileOpened: onProfileOpened,
                ),
                const SizedBox(height: 20),
                WeekStrip(
                  today: today,
                  selectedDate: selectedDate,
                  onDateSelected: onDateSelected,
                ),
                const SizedBox(height: 24),
                Text(
                  isToday ? 'Twój dzień' : _longDate(context, selectedDate),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.4,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6,
                  children: [
                    for (final area in areas)
                      Expanded(
                        child: Pebble(
                          area: area,
                          date: selectedDate,
                          frozen: !isToday,
                          beforeStart:
                              profile?.isBeforeStart(selectedDate) ?? false,
                          selected: area == selectedArea,
                          onTap: isToday && area.tilesBuilder != null
                              ? () => onAreaSelected(
                                  area == selectedArea ? null : area.id,
                                )
                              : null,
                        ),
                      ),
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: selectedArea == null
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: AreaTiles(
                            key: ValueKey(selectedArea.id),
                            area: selectedArea,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// E.g. "Środa, 25 listopada".
String _longDate(BuildContext context, DateTime date) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return toBeginningOfSentenceCase(
    DateFormat('EEEE, d MMMM', locale).format(date),
  );
}
