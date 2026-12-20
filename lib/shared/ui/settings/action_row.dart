import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A settings row that does something at once, e.g. "Send code" or
/// "Sign out".
///
/// Without [onTap] the row is greyed out and does not react to a tap.
class ActionRow extends StatelessWidget {
  const ActionRow({
    super.key,
    required this.label,
    required this.onTap,
    this.destructive = false,
  });

  final String label;
  final VoidCallback? onTap;

  /// Whether the action takes something away, e.g. signing out.
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = switch ((onTap, destructive)) {
      (null, _) => AppColors.inkSubtle,
      (_, true) => AppColors.dangerInk,
      _ => AppColors.brand600,
    };

    return Semantics(
      button: true,
      enabled: onTap != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
