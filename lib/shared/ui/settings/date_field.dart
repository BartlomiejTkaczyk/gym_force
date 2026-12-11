import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// A calendar day that opens the date picker when tapped. Without a [date]
/// it reads "Wybierz".
class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.date,
    required this.firstDate,
    required this.lastDate,
    required this.onChanged,
  });

  /// Names the day for screen readers, e.g. "Start planu".
  final String label;
  final DateTime? date;

  /// The first and the last day that can be picked.
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onChanged;

  Future<void> _pick(BuildContext context) async {
    final today = DateTime.now();
    final shown = date ?? DateTime(today.year, today.month, today.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: shown.isBefore(firstDate)
          ? firstDate
          : shown.isAfter(lastDate)
          ? lastDate
          : shown,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked == null) return;
    onChanged(DateTime(picked.year, picked.month, picked.day));
  }

  @override
  Widget build(BuildContext context) {
    final date = this.date;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final text = date == null
        ? 'Wybierz'
        : DateFormat('d MMM y', locale).format(date);

    return Semantics(
      button: true,
      label: label,
      value: text,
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
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: date == null ? FontWeight.w400 : FontWeight.w500,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: date == null ? AppColors.inkSubtle : AppColors.ink,
                ),
              ),
              const Icon(
                Icons.calendar_today_outlined,
                size: 17,
                color: AppColors.ink,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
