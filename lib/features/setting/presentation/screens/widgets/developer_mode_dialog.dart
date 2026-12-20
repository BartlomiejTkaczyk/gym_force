import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_dialog.dart';
import 'package:material_ui/material_ui.dart';

/// Asks whether to turn developer mode on. Completes with true only when
/// the user agrees; a tap outside counts as "Cancel".
Future<bool> showDeveloperModeDialog(BuildContext context) async {
  final agreed = await showAppDialog<bool>(
    context,
    builder: (context) => AppDialog(
      title: context.l10n.settingDeveloperDialogTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.settingDeveloperDialogBody,
            style: const TextStyle(
              fontSize: 14,
              height: 1.35,
              color: AppColors.inkMuted,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: AppDialogButton(
                  label: context.l10n.commonCancel,
                  onTap: () => Navigator.of(context).pop(false),
                ),
              ),
              Expanded(
                child: AppDialogButton(
                  label: context.l10n.settingDeveloperDialogConfirm,
                  primary: true,
                  onTap: () => Navigator.of(context).pop(true),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
  return agreed ?? false;
}
