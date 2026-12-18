import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/glass_card.dart';
import 'package:material_ui/material_ui.dart';

/// The way to the full view of KPI: one card that is a button.
class OverviewLinkTile extends StatelessWidget {
  const OverviewLinkTile({super.key, required this.onOpened});

  final VoidCallback onOpened;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onOpened,
      child: GlassCard(
        padding: const EdgeInsets.fromLTRB(12, 12, 16, 12),
        child: Row(
          spacing: 12,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Color(0xFFC8DCD5),
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
              child: const Icon(
                Icons.speed,
                size: 22,
                color: Color(0xFF2E5148),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.kpiOverviewTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.25,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    context.l10n.kpiOverviewSubtitle,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: AppColors.night900,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward,
                size: 17,
                color: Color(0xFFFFFFFF),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
