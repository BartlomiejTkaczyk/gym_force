import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:material_ui/material_ui.dart';

/// Seven buttons, Monday first. A tap adds the day or takes it away.
class WeekdayPicker extends StatelessWidget {
  const WeekdayPicker({
    super.key,
    required this.label,
    required this.selected,
    required this.onToggled,
  });

  /// Names the days for screen readers, e.g. "Dni treningowe".
  final String label;

  /// The chosen days, by [DateTime.weekday].
  final Set<int> selected;
  final ValueChanged<int> onToggled;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    container: true,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        spacing: 4,
        children: [
          for (
            var weekday = DateTime.monday;
            weekday <= DateTime.sunday;
            weekday++
          )
            Expanded(
              child: _DayButton(
                weekday: weekday,
                chosen: selected.contains(weekday),
                onTap: () => onToggled(weekday),
              ),
            ),
        ],
      ),
    ),
  );
}

class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.weekday,
    required this.chosen,
    required this.onTap,
  });

  final int weekday;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    toggled: chosen,
    label: WeekdayNames.of(context).full(weekday),
    // Leaving out what is below takes its tap away from screen readers too.
    excludeSemantics: true,
    onTap: onTap,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: chosen ? AppColors.night900 : const Color(0x99FFFFFF),
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          border: Border.all(
            color: chosen ? AppColors.night900 : const Color(0x1A292B26),
          ),
        ),
        child: Text(
          WeekdayNames.of(context).short(weekday),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: chosen ? const Color(0xFFFFFFFF) : AppColors.inkMuted,
          ),
        ),
      ),
    ),
  );
}
