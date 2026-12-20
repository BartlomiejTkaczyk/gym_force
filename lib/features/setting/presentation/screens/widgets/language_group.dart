import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:material_ui/material_ui.dart';

/// The language of the app: the phone's, or one the user chooses. The
/// current [choice] is ticked; a tap on another calls [onChosen].
class LanguageGroup extends StatelessWidget {
  const LanguageGroup({
    super.key,
    required this.choice,
    required this.onChosen,
  });

  final LanguageChoice choice;
  final ValueChanged<LanguageChoice> onChosen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SettingsGroup(
      title: l10n.settingLanguageTitle,
      note: l10n.settingLanguageNote,
      children: [
        for (final option in LanguageChoice.values)
          _LanguageRow(
            label: switch (option) {
              LanguageChoice.system => l10n.settingLanguageSystem,
              LanguageChoice.german => l10n.settingLanguageGerman,
              LanguageChoice.english => l10n.settingLanguageEnglish,
              LanguageChoice.spanish => l10n.settingLanguageSpanish,
              LanguageChoice.french => l10n.settingLanguageFrench,
              LanguageChoice.polish => l10n.settingLanguagePolish,
              LanguageChoice.portuguese => l10n.settingLanguagePortuguese,
              LanguageChoice.hindi => l10n.settingLanguageHindi,
            },
            selected: option == choice,
            onTap: () => onChosen(option),
          ),
      ],
    );
  }
}

/// One option: its name, and a tick when it is the current one, which has
/// nothing to do on a tap.
class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    checked: selected,
    inMutuallyExclusiveGroup: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: selected ? null : onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.ink,
                  ),
                ),
              ),
              if (selected)
                const Icon(Icons.check, size: 20, color: AppColors.brand600),
            ],
          ),
        ),
      ),
    ),
  );
}
