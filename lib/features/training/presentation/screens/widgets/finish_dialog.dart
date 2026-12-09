import 'package:health_force_mockup/features/training/presentation/screens/widgets/session_dialog.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/formatters/plural.dart';
import 'package:material_ui/material_ui.dart';

/// "Zakończyć trening?", asked when [setsLeft] sets are still to do.
/// Completes with true only on "Zakończ"; "Ćwiczę dalej", a tap outside or
/// the back button count as no.
Future<bool> showFinishDialog(
  BuildContext context, {
  required int setsLeft,
}) async {
  final finish = await showSessionDialog<bool>(
    context,
    builder: (context) => SessionDialogFrame(
      title: 'Zakończyć trening?',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Text(
            'Masz jeszcze $setsLeft '
            '${plural(setsLeft, 'serię', 'serie', 'serii')} do zrobienia. '
            'Zapisane wyniki zostaną.',
            style: const TextStyle(
              fontSize: 14,
              height: 1.35,
              color: AppColors.inkMuted,
            ),
          ),
          const SizedBox(height: 20),
          SessionDialogButtons(
            cancelLabel: 'Ćwiczę dalej',
            onCancel: () => Navigator.pop(context, false),
            confirmLabel: 'Zakończ',
            onConfirm: () => Navigator.pop(context, true),
          ),
        ],
      ),
    ),
  );
  return finish ?? false;
}
