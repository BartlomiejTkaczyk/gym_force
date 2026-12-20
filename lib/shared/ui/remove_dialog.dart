import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Asks the user to confirm removing something for good: [title] as the
/// question, [message] with what goes with it, a cancel button and
/// [confirmLabel], "Usuń" unless given.
///
/// Completes with true only when the user confirms; a tap outside or the
/// back button counts as cancelling.
Future<bool> showRemoveDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    barrierColor: AppColors.night900.withValues(alpha: 0.25),
    builder: (context) => _RemoveDialog(
      title: title,
      message: message,
      confirmLabel: confirmLabel ?? context.l10n.commonRemove,
    ),
  );
  return confirmed ?? false;
}

class _RemoveDialog extends StatelessWidget {
  const _RemoveDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
  });

  final String title;
  final String message;
  final String confirmLabel;

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: const Color(0xFFFFFEFA),
    surfaceTintColor: const Color(0x00000000),
    insetPadding: const EdgeInsets.symmetric(horizontal: 24),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(28)),
      side: BorderSide(color: Color(0xFFDEDFD6)),
    ),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 330),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  height: 1.25,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                  color: AppColors.ink,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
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
                  child: _DialogButton(
                    label: context.l10n.commonCancel,
                    background: const Color(0xFFFFFFFF),
                    foreground: AppColors.ink,
                    onTap: () => Navigator.of(context).pop(false),
                  ),
                ),
                Expanded(
                  child: _DialogButton(
                    label: confirmLabel,
                    background: AppColors.danger,
                    foreground: const Color(0xFFFFFFFF),
                    onTap: () => Navigator.of(context).pop(true),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _DialogButton extends StatelessWidget {
  const _DialogButton({
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
  });

  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          border: Border.all(color: const Color(0x1A292B26)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: foreground,
          ),
        ),
      ),
    ),
  );
}
