import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/food/domain/entities/day_water.dart';
import 'package:gym_force/features/food/presentation/formatters/food_day_format.dart';
import 'package:gym_force/features/food/presentation/tiles/water_tile/water_amount_picker.dart';
import 'package:gym_force/features/food/presentation/tiles/water_tile/water_colors.dart';
import 'package:gym_force/features/food/presentation/tiles/water_tile/water_glass.dart';
import 'package:gym_force/features/food/presentation/view_models/day_water_view_model.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Woda: how much the user has drunk today. On top the litres drunk and the
/// goal; under them the glasses of the goal, filled as far as drunk (a tap
/// fills them up to that glass, a tap on the last full one empties it); at
/// the bottom any other amount to add, picked on two wheels. A change is
/// stored at once.
class WaterTile extends ConsumerWidget {
  const WaterTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final water = ref.watch(dayWaterViewModelProvider(today));

    Future<void> change(int ml) async {
      final result = await ref
          .read(dayWaterViewModelProvider(today).notifier)
          .changeDrunk(ml);
      if (result is Err && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
        );
      }
    }

    return TileCard(
      icon: Icons.local_drink_outlined,
      title: context.l10n.foodWaterTileTitle,
      child: switch (water) {
        AsyncData(:final value) => _Water(value, onChanged: change),
        AsyncError() => Text(
          context.l10n.foodWaterLoadFailed,
          style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
        _ => const SizedBox(height: 96),
      },
    );
  }
}

/// The amount, the glasses, their count and the wheels.
class _Water extends HookWidget {
  const _Water(this.water, {required this.onChanged});

  final DayWater water;

  /// Called with the new total drunk, in millilitres.
  final ValueChanged<int> onChanged;

  /// Glasses in one row; more than that go in two rows.
  static const _rowMax = 8;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final DayWater(:drunkMl, :goalGlasses, :glassMl) = water;
    // How much there was before the last change: the water rises (or sinks)
    // glass after glass from there.
    final fromMl = usePrevious(drunkMl) ?? drunkMl;

    void fillTo(int index) {
      final top = (index + 1) * glassMl;
      onChanged(top == drunkMl ? index * glassMl : top);
    }

    final next = drunkMl ~/ glassMl;
    final start = drunkMl >= fromMl
        ? fromMl ~/ glassMl
        : (fromMl / glassMl).ceil() - 1;
    Duration delayOf(int index) =>
        Duration(milliseconds: (index - start).abs().clamp(0, 5) * 60);
    final columns = goalGlasses <= _rowMax
        ? goalGlasses
        : (goalGlasses + 1) ~/ 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Amount(drunkMl: drunkMl, goalMl: water.goalMl),
        const SizedBox(height: 12),
        Semantics(
          container: true,
          label: l10n.foodWaterGlassesLabel,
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
                          level: ((drunkMl - index * glassMl) / glassMl).clamp(
                            0.0,
                            1.0,
                          ),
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
                l10n.foodWaterGlassesOf(
                  formatDecimal(
                    (drunkMl / glassMl * 10).round() / 10,
                    l10n.localeName,
                  ),
                  goalGlasses,
                ),
              ),
              Text(
                l10n.foodWaterGlassSize(
                  '${formatWhole(glassMl, l10n.localeName)} ml',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Divider(height: 1, thickness: 1, color: Color(0x1A292B26)),
        const SizedBox(height: 8),
        WaterAmountPicker(onAdded: (ml) => onChanged(drunkMl + ml)),
      ],
    );
  }
}

/// The drop, the litres drunk big and the goal beside them.
class _Amount extends StatelessWidget {
  const _Amount({required this.drunkMl, required this.goalMl});

  final int drunkMl;
  final int goalMl;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final drunk = formatLitersAmount(drunkMl, l10n.localeName);
    final goal = '${formatLitersAmount(goalMl, l10n.localeName)} l';
    return Semantics(
      label: l10n.foodWaterDrunk('$drunk l', goal),
      excludeSemantics: true,
      child: Row(
        spacing: 8,
        children: [
          const Stack(
            children: [
              Icon(Icons.water_drop, size: 26, color: WaterColors.light),
              Icon(
                Icons.water_drop_outlined,
                size: 26,
                color: WaterColors.deep,
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                drunk,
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
                l10n.foodGoalOf(goal),
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.inkSubtle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
