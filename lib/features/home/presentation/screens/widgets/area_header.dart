import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/pebble/pebble_status.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The line over what the selected Area shows: its name and, on the right,
/// its status on [date] in words.
class AreaHeader extends ConsumerWidget {
  const AreaHeader({
    super.key,
    required this.area,
    required this.date,
    this.frozen = false,
    this.beforeStart = false,
  });

  final DayArea area;
  final DateTime date;

  /// Whether the day is over. The status is then worded as a result.
  final bool frozen;

  /// Whether [date] comes before the user's start. The day was not rated:
  /// there was nothing to do.
  final bool beforeStart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Null while the status is not known. Only the name is shown then.
    final status = beforeStart
        ? DayAreaStatus.none
        : ref.watch(area.statusProvider(date)).value;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 12,
      children: [
        Semantics(
          header: true,
          child: Text(
            area.name(context.l10n),
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.4,
              color: AppColors.ink,
            ),
          ),
        ),
        // The longer of the two: it is the one to wrap on a narrow screen.
        if (status != null)
          Flexible(
            child: PebbleStatusLine(status: status, frozen: frozen),
          ),
      ],
    );
  }
}
