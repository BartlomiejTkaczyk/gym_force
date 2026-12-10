import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_look.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:material_ui/material_ui.dart';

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
String pebbleStatusLabel(DayAreaStatus status, {required bool frozen}) =>
    switch (status) {
      DayAreaStatus.none =>
        frozen ? 'Nic do zrobienia' : 'Nic nie trzeba robić',
      DayAreaStatus.todo => 'Wymaga akcji',
      DayAreaStatus.active => 'W trakcie',
      DayAreaStatus.done => frozen ? 'Zrobione' : 'Właśnie zrobione',
      DayAreaStatus.postponed => 'Odłożone',
      DayAreaStatus.missed => 'Niewykonane',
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
            pebbleStatusLabel(status, frozen: frozen),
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
