import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// A measurement shown on the full view of KPI.
enum MeasureTab {
  weight(Icons.monitor_weight_outlined),
  strength(Icons.fitness_center),
  circumferences(Icons.straighten),
  photos(Icons.photo_camera_outlined);

  const MeasureTab(this.icon);

  String label(AppLocalizations l10n) => switch (this) {
    weight => l10n.commonWeight,
    strength => l10n.kpiStrengthTitle,
    circumferences => l10n.kpiCircumferencesTitle,
    photos => l10n.kpiPhotosTab,
  };

  final IconData icon;
}

/// The menu of the four measurements: one is chosen, and the dark thumb
/// slides under it with a little spring.
class MeasureTabs extends StatelessWidget {
  const MeasureTabs({super.key, required this.value, required this.onChanged});

  final MeasureTab value;
  final ValueChanged<MeasureTab> onChanged;

  /// The height of the menu.
  static const height = 50.0;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      color: const Color(0xFFEAEAE3),
      borderRadius: const BorderRadius.all(Radius.circular(17)),
      border: Border.all(
        color: const Color(0x0D292B26),
        strokeAlign: BorderSide.strokeAlignOutside,
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0x66343828),
          offset: Offset(0, 10),
          blurRadius: 22,
          spreadRadius: -16,
        ),
      ],
    ),
    child: Stack(
      children: [
        AnimatedAlign(
          duration: const Duration(milliseconds: 440),
          curve: const Cubic(0.34, 1.28, 0.64, 1),
          alignment: Alignment(
            -1 + 2 * value.index / (MeasureTab.values.length - 1),
            0,
          ),
          child: FractionallySizedBox(
            widthFactor: 1 / MeasureTab.values.length,
            heightFactor: 1,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF4C5548), AppColors.night900],
                ),
                borderRadius: BorderRadius.all(Radius.circular(14)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x99262C27),
                    offset: Offset(0, 8),
                    blurRadius: 16,
                    spreadRadius: -8,
                  ),
                ],
              ),
            ),
          ),
        ),
        Row(
          children: [
            for (final tab in MeasureTab.values)
              Expanded(
                child: _Tab(
                  tab: tab,
                  chosen: tab == value,
                  onTap: () => onChanged(tab),
                ),
              ),
          ],
        ),
      ],
    ),
  );
}

class _Tab extends StatelessWidget {
  const _Tab({required this.tab, required this.chosen, required this.onTap});

  final MeasureTab tab;
  final bool chosen;
  final VoidCallback onTap;

  static const _duration = Duration(milliseconds: 260);

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: chosen,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              AnimatedScale(
                duration: const Duration(milliseconds: 320),
                curve: const Cubic(0.34, 1.56, 0.64, 1),
                scale: chosen ? 1.1 : 1,
                child: TweenAnimationBuilder<Color?>(
                  duration: _duration,
                  tween: ColorTween(
                    end: chosen ? AppColors.brand300 : AppColors.inkMuted,
                  ),
                  builder: (context, color, _) =>
                      Icon(tab.icon, size: 15, color: color),
                ),
              ),
              AnimatedDefaultTextStyle(
                duration: _duration,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: chosen ? const Color(0xFFFFFFFF) : AppColors.inkMuted,
                ),
                child: Text(
                  tab.label(context.l10n),
                  maxLines: 1,
                  softWrap: false,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
