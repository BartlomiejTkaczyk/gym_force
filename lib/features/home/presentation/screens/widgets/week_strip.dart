import 'package:health_force_mockup/features/home/presentation/screens/widgets/glass_card.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

const _dayLabels = ['Pn', 'Wt', 'Śr', 'Cz', 'Pt', 'Sb', 'Nd'];

/// Monday to Sunday of the week of [today].
///
/// The selected day is dark. Today and the days before it can be selected;
/// the days after it are inactive.
class WeekStrip extends StatelessWidget {
  const WeekStrip({
    super.key,
    required this.today,
    required this.selectedDate,
    required this.onDateSelected,
  });

  final DateTime today;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  @override
  Widget build(BuildContext context) {
    final monday = DateUtils.addDaysToDate(today, 1 - today.weekday);

    return GlassCard(
      padding: const EdgeInsets.all(6),
      child: Row(
        spacing: 4,
        children: [
          for (var i = 0; i < _dayLabels.length; i++)
            Expanded(
              child: _Day(
                label: _dayLabels[i],
                date: DateUtils.addDaysToDate(monday, i),
                today: today,
                selectedDate: selectedDate,
                onDateSelected: onDateSelected,
              ),
            ),
        ],
      ),
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({
    required this.label,
    required this.date,
    required this.today,
    required this.selectedDate,
    required this.onDateSelected,
  });

  final String label;
  final DateTime date;
  final DateTime today;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  @override
  Widget build(BuildContext context) {
    final isSelected = DateUtils.isSameDay(date, selectedDate);
    final isFuture = date.isAfter(today);

    return Semantics(
      button: true,
      enabled: !isFuture,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: isFuture ? null : () => onDateSelected(date),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          constraints: const BoxConstraints(minHeight: 56),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.night900 : const Color(0x0012163A),
            borderRadius: const BorderRadius.all(Radius.circular(22)),
            boxShadow: [
              if (isSelected)
                const BoxShadow(
                  color: Color(0x33141833),
                  offset: Offset(0, 4),
                  blurRadius: 8,
                  spreadRadius: -2,
                ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? const Color(0xB3FFFFFF)
                      : AppColors.inkMuted.withValues(
                          alpha: isFuture ? 0.6 : 1,
                        ),
                ),
              ),
              Text(
                '${date.day}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: isSelected
                      ? const Color(0xFFFFFFFF)
                      : isFuture
                      ? AppColors.inkSubtle
                      : AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
