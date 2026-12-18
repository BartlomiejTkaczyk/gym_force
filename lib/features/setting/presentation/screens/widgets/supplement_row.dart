import 'package:gym_force/features/setting/domain/entities/supplement.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/supplements/supplement_art.dart';
import 'package:gym_force/shared/supplements/supplement_palette.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/time_format.dart';
import 'package:gym_force/shared/ui/settings/field_box.dart';
import 'package:gym_force/shared/ui/settings/settings_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// One supplement in the food settings: its picture, name and dose and a way
/// to remove it, with its daily reminder under them.
///
/// [autofocus] puts the cursor in the name.
class SupplementRow extends StatelessWidget {
  const SupplementRow({
    super.key,
    required this.supplement,
    this.autofocus = false,
    required this.onLookOpened,
    required this.onNameChanged,
    required this.onDoseChanged,
    required this.onReminderChanged,
    required this.onDeleted,
  });

  final Supplement supplement;
  final bool autofocus;
  final VoidCallback onLookOpened;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<String> onDoseChanged;

  /// Gets the minutes from midnight, or null when the reminder is removed.
  final ValueChanged<int?> onReminderChanged;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context) {
    // How screen readers name a supplement without a name yet.
    final name = supplement.name.isEmpty
        ? context.l10n.settingSupplementNew
        : supplement.name;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8,
            children: [
              _LookButton(
                supplement: supplement,
                name: name,
                onTap: onLookOpened,
              ),
              Expanded(
                child: SettingsTextField(
                  label: context.l10n.settingSupplementName,
                  value: supplement.name,
                  placeholder: context.l10n.settingName,
                  autofocus: autofocus,
                  onChanged: onNameChanged,
                ),
              ),
              SizedBox(
                width: 96,
                child: SettingsTextField(
                  label: context.l10n.settingSupplementDoseLabel(name),
                  value: supplement.dose,
                  placeholder: context.l10n.settingSupplementDose,
                  onChanged: onDoseChanged,
                ),
              ),
              _IconAction(
                icon: Icons.delete_outline,
                size: 40,
                color: const Color(0xFF873E2F),
                semanticLabel: context.l10n.settingSupplementRemoveLabel(name),
                onTap: onDeleted,
              ),
            ],
          ),
          const SizedBox(height: 6),
          _Reminder(
            name: name,
            minuteOfDay: supplement.reminderMinuteOfDay,
            onChanged: onReminderChanged,
          ),
        ],
      ),
    );
  }
}

/// The supplement's picture; a tap opens the choice of shape and colour.
class _LookButton extends StatelessWidget {
  const _LookButton({
    required this.supplement,
    required this.name,
    required this.onTap,
  });

  final Supplement supplement;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shape = supplement.shape;
    final color = supplement.color;

    return Semantics(
      button: true,
      label: l10n.settingSupplementLookLabel(
        name,
        shape.label(l10n),
        color.label(l10n),
      ),
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            border: Border.all(color: const Color(0x1A292B26)),
            gradient: RadialGradient(
              center: const Alignment(0, -0.3),
              radius: 0.82,
              colors: [
                const Color(0xFFFFFFFF),
                color.tones.light.withValues(alpha: 0.53),
              ],
            ),
          ),
          child: SupplementArt(
            shape: shape,
            color: color,
            width: 32,
            tilt: shape.tilt,
          ),
        ),
      ),
    );
  }
}

/// The daily reminder: "Dodaj przypomnienie", then a time that can be
/// changed or removed.
class _Reminder extends StatelessWidget {
  const _Reminder({
    required this.name,
    required this.minuteOfDay,
    required this.onChanged,
  });

  final String name;
  final int? minuteOfDay;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final minuteOfDay = this.minuteOfDay;

    if (minuteOfDay == null) {
      return Semantics(
        button: true,
        label: context.l10n.settingSupplementReminderAddLabel(name),
        // Leaving out what is below takes its tap away from screen readers
        // too.
        excludeSemantics: true,
        onTap: () => onChanged(Supplement.newReminderMinuteOfDay),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onChanged(Supplement.newReminderMinuteOfDay),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 36),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 6,
                children: [
                  const Icon(
                    Icons.notifications_none,
                    size: 17,
                    color: AppColors.brand600,
                  ),
                  Flexible(
                    child: Text(
                      context.l10n.settingSupplementReminderAdd,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.brand600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final time = formatLocalTimeOfDay(context, minuteOfDay);

    return Row(
      spacing: 8,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4),
          child: Icon(
            Icons.notifications_none,
            size: 17,
            color: AppColors.inkMuted,
          ),
        ),
        Flexible(
          child: ExcludeSemantics(
            child: Text(
              context.l10n.settingSupplementReminder,
              style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
          ),
        ),
        Semantics(
          button: true,
          label: context.l10n.settingSupplementReminderLabel(name, time),
          // Leaving out what is below takes its tap away from screen readers
          // too.
          excludeSemantics: true,
          onTap: () => _pickTime(context, minuteOfDay),
          child: GestureDetector(
            onTap: () => _pickTime(context, minuteOfDay),
            child: FieldBox(
              height: 36,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                children: [
                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 15,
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
        ),
        _IconAction(
          icon: Icons.close,
          size: 36,
          color: AppColors.inkMuted,
          semanticLabel: context.l10n.settingSupplementReminderRemoveLabel(
            name,
          ),
          onTap: () => onChanged(null),
        ),
      ],
    );
  }

  /// The phone's own time picker.
  Future<void> _pickTime(BuildContext context, int minuteOfDay) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minuteOfDay ~/ 60, minute: minuteOfDay % 60),
    );
    if (picked != null) onChanged(picked.hour * 60 + picked.minute);
  }
}

/// A square button with only an icon.
class _IconAction extends StatelessWidget {
  const _IconAction({
    required this.icon,
    required this.size,
    required this.color,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final double size;
  final Color color;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: semanticLabel,
    // Leaving out what is below takes its tap away from screen readers too.
    excludeSemantics: true,
    onTap: onTap,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox.square(
        dimension: size,
        child: Icon(icon, size: 20, color: color),
      ),
    ),
  );
}
