import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The top of a screen opened on top of another: "‹ Wróć" and a large title.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    required this.onBack,
    this.onTitleTap,
  });

  final String title;
  final VoidCallback onBack;

  /// Called on each tap on [title]; without it the title does not react.
  final VoidCallback? onTitleTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BackLink(onTap: onBack),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTitleTap,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 34,
              height: 1.25,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.85,
              color: AppColors.ink,
            ),
          ),
        ),
      ],
    ),
  );
}

/// "‹ Wróć", which leaves a screen opened on top of another. Its chevron
/// lines up with the content under it.
class BackLink extends StatelessWidget {
  const BackLink({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      // The chevron's own margin: moved left, its tip lines up with the
      // content.
      child: Transform.translate(
        offset: const Offset(-8, 0),
        child: SizedBox(
          height: 44,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.chevron_left,
                size: 28,
                color: AppColors.brand600,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Text(
                  context.l10n.commonBack,
                  style: const TextStyle(
                    fontSize: 17,
                    color: AppColors.brand600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
