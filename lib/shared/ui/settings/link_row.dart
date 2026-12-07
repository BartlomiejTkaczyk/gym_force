import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A settings row that opens another screen: an icon, a name with the current
/// value under it, and a chevron.
///
/// Without [onTap] the row has nothing to open: it shows no chevron and does
/// not react to a tap.
class LinkRow extends StatelessWidget {
  const LinkRow({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.onTap,
  });

  /// Usually a [RowIcon].
  final Widget icon;
  final String label;

  /// The current value in one line, usually a [Text]. The row gives it its
  /// look.
  final Widget? value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final value = this.value;

    return Semantics(
      button: onTap != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              spacing: 12,
              children: [
                icon,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.ink,
                        ),
                      ),
                      if (value != null)
                        DefaultTextStyle(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.inkMuted,
                          ),
                          child: value,
                        ),
                    ],
                  ),
                ),
                if (onTap != null)
                  const Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: AppColors.inkSubtle,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The square coloured icon at the start of a [LinkRow]. Shows [icon] or, if
/// there is none, [letter].
class RowIcon extends StatelessWidget {
  const RowIcon({
    super.key,
    this.icon,
    this.letter,
    required this.background,
    required this.foreground,
  }) : assert(icon != null || letter != null, 'Give an icon or a letter.');

  final IconData? icon;
  final String? letter;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;

    return ExcludeSemantics(
      child: Container(
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: const BorderRadius.all(Radius.circular(12)),
        ),
        child: icon != null
            ? Icon(icon, size: 18, color: foreground)
            : Text(
                letter ?? '',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: foreground,
                ),
              ),
      ),
    );
  }
}
