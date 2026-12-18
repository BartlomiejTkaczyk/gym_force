import 'package:gym_force/features/setting/presentation/formatters/food_formats.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// What the water settings add up to: the water to drink in a day.
class DailyWaterRow extends StatelessWidget {
  const DailyWaterRow({
    super.key,
    required this.glasses,
    required this.glassMl,
  });

  final int glasses;
  final int glassMl;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: const Color(0xA6E2EADD),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Text(
              context.l10n.settingFoodDailyWater,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.ink,
              ),
            ),
          ),
          Semantics(
            liveRegion: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatLiters(glasses * glassMl, context.l10n.localeName),
                  style: const TextStyle(
                    fontSize: 22,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    fontFeatures: [FontFeature.tabularFigures()],
                    color: Color(0xFF48604A),
                  ),
                ),
                Text(
                  '$glasses × $glassMl ml',
                  style: const TextStyle(
                    fontSize: 12,
                    fontFeatures: [FontFeature.tabularFigures()],
                    color: AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
