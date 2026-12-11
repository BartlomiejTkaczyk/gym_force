import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Shows a pop-up over the dimmed screen; a tap outside closes it.
Future<T?> showAppDialog<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) => showDialog<T>(
  context: context,
  barrierColor: AppColors.night900.withValues(alpha: 0.25),
  builder: builder,
);

/// The frame of a pop-up: a rounded card with a [title] and what it holds
/// under it.
class AppDialog extends StatelessWidget {
  const AppDialog({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: AppColors.surface,
    surfaceTintColor: const Color(0x00000000),
    insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(28)),
      side: BorderSide(color: AppColors.rule),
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
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    ),
  );
}

/// A button at the bottom of an [AppDialog]: white with a thin edge, or dark when
/// [primary]. Without [onTap] it is faded and does nothing.
class AppDialogButton extends StatelessWidget {
  const AppDialogButton({
    super.key,
    required this.label,
    this.primary = false,
    required this.onTap,
  });

  final String label;
  final bool primary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    enabled: onTap != null,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: onTap == null ? 0.4 : 1,
        child: Container(
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: primary ? AppColors.night900 : const Color(0xFFFFFFFF),
            borderRadius: const BorderRadius.all(Radius.circular(16)),
            border: primary ? null : Border.all(color: const Color(0x1A292B26)),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: primary ? FontWeight.w600 : FontWeight.w500,
              color: primary ? const Color(0xFFFFFFFF) : AppColors.ink,
            ),
          ),
        ),
      ),
    ),
  );
}
