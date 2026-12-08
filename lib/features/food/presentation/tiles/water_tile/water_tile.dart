import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/dev/sample_food_day.dart';
import 'package:health_force_mockup/features/food/presentation/formatters/food_day_format.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/water_tile/water_amount_picker.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/water_tile/water_colors.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/water_tile/water_glass.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/formatters/plural.dart';
import 'package:health_force_mockup/shared/ui/tile_card.dart';
import 'package:material_ui/material_ui.dart';

/// Woda: how much the user has drunk today. On top the litres drunk and the
/// goal; under them the glasses of the goal, filled as far as drunk (a tap
/// fills them up to that glass, a tap on the last full one empties it); at
/// the bottom any other amount to add, picked on two wheels.
///
/// Shows made-up data for now; a change lasts until the Tile is rebuilt.
class WaterTile extends HookWidget {
  const WaterTile({super.key});

  /// Glasses in one row; more than that go in two rows.
  static const _rowMax = 8;

  /// The most one day can hold.
  static const _maxMl = 10000;

  @override
  Widget build(BuildContext context) {
    const goalGlasses = SampleFoodDay.waterGoalGlasses;
    const glassMl = SampleFoodDay.glassMl;
    final drunkMl = useState(SampleFoodDay.waterDrunkMl);
    // How much there was before the last change: the water rises (or sinks)
    // glass after glass from there.
    final fromMl = useState(SampleFoodDay.waterDrunkMl);

    void change(int ml) {
      fromMl.value = drunkMl.value;
      drunkMl.value = ml.clamp(0, _maxMl);
    }

    void fillTo(int index) {
      final top = (index + 1) * glassMl;
      change(top == drunkMl.value ? index * glassMl : top);
    }

    final next = drunkMl.value ~/ glassMl;
    final start = drunkMl.value >= fromMl.value
        ? fromMl.value ~/ glassMl
        : (fromMl.value / glassMl).ceil() - 1;
    Duration delayOf(int index) =>
        Duration(milliseconds: (index - start).abs().clamp(0, 5) * 60);
    const columns = goalGlasses <= _rowMax
        ? goalGlasses
        : (goalGlasses + 1) ~/ 2;

    return TileCard(
      icon: Icons.local_drink_outlined,
      title: 'Woda',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Amount(drunkMl: drunkMl.value, goalMl: goalGlasses * glassMl),
          const SizedBox(height: 12),
          Semantics(
            container: true,
            label: 'Wypite szklanki',
            child: LayoutBuilder(
              builder: (context, constraints) {
                // The cells touch, so there is no dead space between the
                // glasses; the outer ones line up with the content.
                final cell = ((constraints.maxWidth + 6) / columns).clamp(
                  0.0,
                  46.0,
                );
                return Transform.translate(
                  offset: const Offset(-3, 0),
                  child: Wrap(
                    children: [
                      for (var index = 0; index < goalGlasses; index++)
                        SizedBox(
                          width: cell,
                          child: WaterGlassButton(
                            number: index + 1,
                            level: ((drunkMl.value - index * glassMl) / glassMl)
                                .clamp(0.0, 1.0),
                            next: index == next,
                            delay: delayOf(index),
                            onTap: () => fillTo(index),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          DefaultTextStyle.merge(
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.inkMuted,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${formatDecimal((drunkMl.value / glassMl * 10).round() / 10)}'
                  ' z $goalGlasses '
                  '${plural(goalGlasses, 'szklanki', 'szklanek', 'szklanek')}',
                ),
                Text('jedna to ${formatWhole(glassMl)} ml'),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 1, color: Color(0x1A141833)),
          const SizedBox(height: 8),
          WaterAmountPicker(onAdded: (ml) => change(drunkMl.value + ml)),
        ],
      ),
    );
  }
}

/// The drop, the litres drunk big and the goal beside them.
class _Amount extends StatelessWidget {
  const _Amount({required this.drunkMl, required this.goalMl});

  final int drunkMl;
  final int goalMl;

  @override
  Widget build(BuildContext context) => Semantics(
    label:
        'Wypite ${formatLitersAmount(drunkMl)} l z ${formatLitersAmount(goalMl)} l',
    excludeSemantics: true,
    child: Row(
      spacing: 8,
      children: [
        const Stack(
          children: [
            Icon(Icons.water_drop, size: 26, color: WaterColors.light),
            Icon(Icons.water_drop_outlined, size: 26, color: WaterColors.deep),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              formatLitersAmount(drunkMl),
              style: const TextStyle(
                fontSize: 38,
                height: 1,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.8,
                fontFeatures: [FontFeature.tabularFigures()],
                color: AppColors.ink,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'l',
              style: TextStyle(
                fontSize: 22,
                height: 1,
                fontWeight: FontWeight.w500,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'z ${formatLitersAmount(goalMl)} l',
              style: const TextStyle(fontSize: 15, color: AppColors.inkSubtle),
            ),
          ],
        ),
      ],
    ),
  );
}
