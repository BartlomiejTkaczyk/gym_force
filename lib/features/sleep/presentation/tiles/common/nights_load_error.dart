import 'package:flutter/widgets.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/glass_card.dart';

/// Shown in place of a Sleep Tile when its nights or the sleep settings could
/// not be read, with a way to try again.
class NightsLoadError extends StatelessWidget {
  const NightsLoadError({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => GlassCard(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.sleepNightsLoadFailed,
          style: const TextStyle(fontSize: 13, height: 1.5, color: AppColors.inkMuted),
        ),
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onRetry,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                context.l10n.commonRetry,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.brand600,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
