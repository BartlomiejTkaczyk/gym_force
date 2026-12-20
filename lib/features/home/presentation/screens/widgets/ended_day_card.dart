import 'package:gym_force/features/home/presentation/screens/widgets/pebble/pebble.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/glass_card.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// What an Area shows on a day that is over: its Pebble under ice, the
/// [date], and the way back to today.
class EndedDayCard extends StatelessWidget {
  const EndedDayCard({
    super.key,
    required this.area,
    required this.date,
    this.beforeStart = false,
    required this.onTodayOpened,
  });

  final DayArea area;
  final DateTime date;

  /// Whether [date] comes before the user's start. The day was not rated:
  /// the Pebble shows that there was nothing to do.
  final bool beforeStart;

  /// Called when "Wróć do dziś" is tapped.
  final VoidCallback onTodayOpened;

  @override
  Widget build(BuildContext context) => GlassCard(
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
    child: Column(
      children: [
        // The Area's name and status are just over the card.
        ExcludeSemantics(
          child: Pebble(
            area: area,
            date: date,
            size: 88,
            frozen: true,
            beforeStart: beforeStart,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _longDate(context, date),
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          context.l10n.homeDayEnded,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13.5,
            height: 1.375,
            color: AppColors.inkMuted,
          ),
        ),
        const SizedBox(height: 20),
        Semantics(
          button: true,
          child: GestureDetector(
            onTap: onTodayOpened,
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                color: AppColors.night900,
                borderRadius: BorderRadius.all(Radius.circular(16)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1A000000),
                    offset: Offset(0, 4),
                    blurRadius: 6,
                    spreadRadius: -1,
                  ),
                  BoxShadow(
                    color: Color(0x1A000000),
                    offset: Offset(0, 2),
                    blurRadius: 4,
                    spreadRadius: -2,
                  ),
                ],
              ),
              // Only as wide as its text.
              child: Center(
                widthFactor: 1,
                child: Text(
                  context.l10n.homeBackToToday,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// E.g. "Środa, 25 listopada", "Wednesday, November 25".
String _longDate(BuildContext context, DateTime date) {
  final locale = context.l10n.localeName;
  return toBeginningOfSentenceCase(
    DateFormat.MMMMEEEEd(locale).format(date),
    locale,
  );
}
