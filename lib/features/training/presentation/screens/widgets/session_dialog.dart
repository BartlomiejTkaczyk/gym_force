import 'dart:ui';

import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Shows a dialog of the training screen over it: the screen dims and
/// blurs, the dialog grows in. A tap outside or the back button closes it
/// with null.
Future<T?> showSessionDialog<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) => showGeneralDialog<T>(
  context: context,
  barrierDismissible: true,
  barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
  barrierColor: AppColors.night900.withValues(alpha: 0.25),
  transitionDuration: MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : const Duration(milliseconds: 250),
  pageBuilder: (context, animation, secondaryAnimation) => builder(context),
  transitionBuilder: (context, animation, secondaryAnimation, child) {
    final eased = animation.drive(
      CurveTween(curve: const Cubic(0.32, 0.72, 0, 1)),
    );
    return Stack(
      children: [
        // The screen behind, blurred.
        Positioned.fill(
          child: IgnorePointer(
            child: FadeTransition(
              opacity: animation,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
        FadeTransition(
          opacity: eased,
          child: ScaleTransition(
            scale: eased.drive(Tween(begin: 0.94, end: 1)),
            child: child,
          ),
        ),
      ],
    );
  },
);

/// The white card of a dialog with its [title] on top.
class SessionDialogFrame extends StatelessWidget {
  const SessionDialogFrame({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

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
      child: SingleChildScrollView(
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
            child,
          ],
        ),
      ),
    ),
  );
}

/// The two buttons at the bottom of a dialog: a light one on the left and
/// a dark one on the right. A null [onConfirm] dims the dark one.
class SessionDialogButtons extends StatelessWidget {
  const SessionDialogButtons({
    super.key,
    required this.cancelLabel,
    required this.onCancel,
    required this.confirmLabel,
    required this.onConfirm,
  });

  final String cancelLabel;
  final VoidCallback onCancel;
  final String confirmLabel;
  final VoidCallback? onConfirm;

  static const _shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
  );

  @override
  Widget build(BuildContext context) => Row(
    spacing: 8,
    children: [
      Expanded(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: FilledButton(
            onPressed: onCancel,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFFFFFF),
              foregroundColor: AppColors.ink,
              shape: _shape.copyWith(
                side: const BorderSide(color: Color(0x1A292B26)),
              ),
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            child: Text(cancelLabel, textAlign: TextAlign.center),
          ),
        ),
      ),
      Expanded(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: FilledButton(
            onPressed: onConfirm,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.night900,
              disabledBackgroundColor: AppColors.night900.withValues(
                alpha: 0.4,
              ),
              foregroundColor: const Color(0xFFFFFFFF),
              disabledForegroundColor: const Color(0xFFFFFFFF),
              shape: _shape,
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Text(confirmLabel, textAlign: TextAlign.center),
          ),
        ),
      ),
    ],
  );
}
