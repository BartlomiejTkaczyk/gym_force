import 'package:gym_force/features/training/presentation/screens/widgets/session_dialog.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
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
      title: context.l10n.trainingFinishTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Text(
            context.l10n.trainingFinishMessage(setsLeft),
            style: const TextStyle(
              fontSize: 14,
              height: 1.35,
              color: AppColors.inkMuted,
            ),
          ),
          const SizedBox(height: 20),
          SessionDialogButtons(
            cancelLabel: context.l10n.trainingFinishContinue,
            onCancel: () => Navigator.pop(context, false),
            confirmLabel: context.l10n.trainingFinishConfirm,
            onConfirm: () => Navigator.pop(context, true),
          ),
        ],
      ),
    ),
  );
  return finish ?? false;
}
