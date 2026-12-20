import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/time_format.dart';
import 'package:material_ui/material_ui.dart';

/// A clock time that opens the time picker when tapped.
class TimeField extends StatelessWidget {
  const TimeField({
    super.key,
    required this.label,
    required this.minuteOfDay,
    required this.onChanged,
  });

  /// Names the time for screen readers, e.g. "Godzina, poniedziałek".
  final String label;

  /// Minutes since midnight.
  final int minuteOfDay;

  /// Called with the picked time, in minutes since midnight.
  final ValueChanged<int> onChanged;

  Future<void> _pick(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minuteOfDay ~/ 60, minute: minuteOfDay % 60),
    );
    if (picked == null) return;
    onChanged(picked.hour * 60 + picked.minute);
  }

  @override
  Widget build(BuildContext context) {
    final time = formatLocalTimeOfDay(context, minuteOfDay);
    return Semantics(
      button: true,
      label: label,
      value: time,
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: () => _pick(context),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _pick(context),
        child: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: const Color(0xB3FFFFFF),
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            border: Border.all(color: const Color(0x1A292B26)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              Text(
                time,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFeatures: [FontFeature.tabularFigures()],
                  color: AppColors.ink,
                ),
              ),
              const Icon(Icons.schedule, size: 18, color: AppColors.ink),
            ],
          ),
        ),
      ),
    );
  }
}
