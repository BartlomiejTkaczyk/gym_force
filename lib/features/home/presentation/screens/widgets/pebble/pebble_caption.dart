import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_look.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The text under a Pebble: the name of the Area and its status, with an icon
/// in the colour of the Pebble.
class PebbleCaption extends StatelessWidget {
  const PebbleCaption({
    super.key,
    required this.name,
    required this.status,
    this.frozen = false,
  });

  final String name;

  /// Null while the status is not known. Only the name is shown then.
  final DayAreaStatus? status;

  /// Whether the day is over. The status is then worded as a result.
  final bool frozen;

  @override
  Widget build(BuildContext context) {
    final status = this.status;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
        if (status != null) ...[
          const SizedBox(height: 2),
          _StatusLine(status: status, frozen: frozen),
        ],
      ],
    );
  }
}

class _StatusLine extends StatelessWidget {
  const _StatusLine({required this.status, required this.frozen});

  final DayAreaStatus status;
  final bool frozen;

  @override
  Widget build(BuildContext context) {
    final ink = PebbleLook.of(status).ink;

    // The icon sits in the line of text, so a longer label wraps centred.
    return Text.rich(
      TextSpan(
        children: [
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Icon(_iconOf(status), size: 13, color: ink),
            ),
          ),
          TextSpan(text: _labelOf(status, frozen: frozen)),
        ],
      ),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 11.5,
        height: 1.25,
        fontWeight: FontWeight.w500,
        color: ink,
      ),
    );
  }
}

IconData _iconOf(DayAreaStatus status) => switch (status) {
  DayAreaStatus.none => Icons.remove_circle_outline,
  DayAreaStatus.todo => Icons.error_outline,
  DayAreaStatus.active => Icons.adjust,
  DayAreaStatus.done => Icons.check_circle_outline,
  DayAreaStatus.postponed => Icons.schedule,
  DayAreaStatus.missed => Icons.highlight_off,
};

String _labelOf(DayAreaStatus status, {required bool frozen}) =>
    switch (status) {
      DayAreaStatus.none =>
        frozen ? 'Nic do zrobienia' : 'Nic nie trzeba robić',
      DayAreaStatus.todo => 'Wymaga akcji',
      DayAreaStatus.active => 'W trakcie',
      DayAreaStatus.done => frozen ? 'Zrobione' : 'Właśnie zrobione',
      DayAreaStatus.postponed => 'Odłożone',
      DayAreaStatus.missed => 'Niewykonane',
    };
