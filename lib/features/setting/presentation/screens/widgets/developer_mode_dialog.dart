import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_dialog.dart';
import 'package:material_ui/material_ui.dart';

/// Asks whether to turn developer mode on. Completes with true only when
/// the user agrees; a tap outside counts as "Anuluj".
Future<bool> showDeveloperModeDialog(BuildContext context) async {
  final agreed = await showAppDialog<bool>(
    context,
    builder: (context) => AppDialog(
      title: 'Czy chcesz uruchomić tryb deweloperski?',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'W Profilu pojawi się „Deweloper”: narzędzia do sprawdzania '
            'aplikacji. Tryb wyłączy się po jej ponownym uruchomieniu.',
            style: TextStyle(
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
                  label: 'Anuluj',
                  onTap: () => Navigator.of(context).pop(false),
                ),
              ),
              Expanded(
                child: AppDialogButton(
                  label: 'Uruchom',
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
