import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/shared/ui/pebble/pebble_look.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Labels only display the last known value, including during a refresh.
DayAreaStatus? watchStatusValue(WidgetRef ref, DayArea area, DateTime date) {
  final status = area.statusProvider(date);
  if (kIsWeb) return ref.watch(status.select((state) => state.value));
  return ref.watch(status).value;
}

/// The icon of [status]. It goes with the colour of a Pebble, which never
/// stands alone.
IconData pebbleStatusIcon(DayAreaStatus status) => switch (status) {
  DayAreaStatus.none => Icons.remove_circle_outline,
  DayAreaStatus.todo => Icons.error_outline,
  DayAreaStatus.active => Icons.adjust,
  DayAreaStatus.done => Icons.check_circle_outline,
  DayAreaStatus.postponed => Icons.schedule,
  DayAreaStatus.missed => Icons.highlight_off,
};

/// [status] in words. On a day that is over ([frozen]) it is worded as a
/// result.
String pebbleStatusLabel(
  AppLocalizations l10n,
  DayAreaStatus status, {
  required bool frozen,
}) => switch (status) {
  DayAreaStatus.none =>
    frozen ? l10n.homePebbleNothingToDo : l10n.homePebbleNothingNeeded,
  DayAreaStatus.todo => l10n.homePebbleNeedsAction,
  DayAreaStatus.active => l10n.homePebbleInProgress,
  DayAreaStatus.done => frozen ? l10n.homePebbleDone : l10n.homePebbleJustDone,
  DayAreaStatus.postponed => l10n.homePebblePostponed,
  DayAreaStatus.missed => l10n.homePebbleMissed,
};

/// [status] as its icon and words, in the colour of its Pebble.
class PebbleStatusLine extends StatelessWidget {
  const PebbleStatusLine({
    super.key,
    required this.status,
    this.frozen = false,
  });

  final DayAreaStatus status;

  /// Whether the day is over.
  final bool frozen;

  @override
  Widget build(BuildContext context) {
    final ink = PebbleLook.of(status).ink;

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Icon(pebbleStatusIcon(status), size: 13, color: ink),
        Flexible(
          child: Text(
            pebbleStatusLabel(context.l10n, status, frozen: frozen),
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: ink,
            ),
          ),
        ),
      ],
    );
  }
}
