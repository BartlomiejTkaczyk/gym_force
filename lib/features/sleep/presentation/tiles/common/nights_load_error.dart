import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/glass_card.dart';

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
        const Text(
          'Nie udało się wczytać nocy.',
          style: TextStyle(fontSize: 13, height: 1.5, color: AppColors.inkMuted),
        ),
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onRetry,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                'Spróbuj ponownie',
                style: TextStyle(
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
