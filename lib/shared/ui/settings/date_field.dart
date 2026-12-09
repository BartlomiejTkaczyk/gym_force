import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// A calendar date that opens the date picker when tapped. Without a [date]
/// it asks for one.
class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.date,
    required this.firstDate,
    required this.lastDate,
    required this.onChanged,
  });

  /// Names the date for screen readers.
  final String label;

  /// Null until a date is picked.
  final DateTime? date;

  /// The earliest and the latest day that can be picked.
  final DateTime firstDate;
  final DateTime lastDate;

  /// Called with the picked day, at midnight.
  final ValueChanged<DateTime> onChanged;

  Future<void> _pick(BuildContext context) async {
    final date = this.date;
    final picked = await showDatePicker(
      context: context,
      initialDate: date == null || date.isAfter(lastDate) ? lastDate : date,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked == null) return;
    onChanged(DateTime(picked.year, picked.month, picked.day));
  }

  @override
  Widget build(BuildContext context) {
    final date = this.date;
    // E.g. "1 gru 2026".
    final text = date == null
        ? 'Wybierz'
        : DateFormat(
            'd MMM y',
            Localizations.localeOf(context).toLanguageTag(),
          ).format(date);

    return Semantics(
      button: true,
      label: label,
      value: text,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _pick(context),
        child: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: const Color(0xB3FFFFFF),
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            border: Border.all(color: const Color(0x1A141833)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: date == null ? AppColors.inkMuted : AppColors.ink,
                ),
              ),
              const Icon(Icons.event, size: 18, color: AppColors.ink),
            ],
          ),
        ),
      ),
    );
  }
}
