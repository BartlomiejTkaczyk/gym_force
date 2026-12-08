import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/dev/sample_food_day.dart';
import 'package:health_force_mockup/features/food/presentation/formatters/food_day_format.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/half_circle_gauge.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/nutrition_colors.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/plate.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/tile_card.dart';
import 'package:material_ui/material_ui.dart';

/// Kalorie i makro: how much the user has eaten today against the goal. On
/// top the plate with the calories around its rim and the macros' portions
/// on it, then the calories eaten; under a line a half circle per macro with
/// the grams inside. Every number can be set by dragging its dot.
///
/// Shows made-up data for now; a change lasts until the Tile is rebuilt.
/// Typing the numbers in and "Edytuj ręcznie" come later.
class NutritionTile extends HookWidget {
  const NutritionTile({super.key});

  static const _goals = {
    Macro.protein: SampleFoodDay.proteinGoalGrams,
    Macro.fat: SampleFoodDay.fatGoalGrams,
    Macro.carbs: SampleFoodDay.carbsGoalGrams,
  };

  @override
  Widget build(BuildContext context) {
    final calories = useState(SampleFoodDay.caloriesEatenKcal);
    final eaten = useState(const {
      Macro.protein: SampleFoodDay.proteinEatenGrams,
      Macro.fat: SampleFoodDay.fatEatenGrams,
      Macro.carbs: SampleFoodDay.carbsEatenGrams,
    });
    const caloriesGoal = SampleFoodDay.caloriesGoalKcal;

    return TileCard(
      icon: Icons.local_fire_department_outlined,
      title: 'Kalorie i makro',
      child: Column(
        children: [
          Plate(
            caloriesEaten: calories.value,
            caloriesGoal: caloriesGoal,
            macroShares: {
              for (final macro in Macro.values)
                macro: _goals[macro]! > 0
                    ? eaten.value[macro]! / _goals[macro]!
                    : 0,
            },
            onCaloriesChanged: (value) => calories.value = value,
          ),
          const SizedBox(height: 8),
          _Calories(eaten: calories.value),
          const SizedBox(height: 8),
          Text(
            'z ${formatWhole(caloriesGoal)} kcal',
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.inkSubtle,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 20),
          const Divider(height: 1, thickness: 1, color: Color(0x1A141833)),
          const SizedBox(height: 20),
          Row(
            spacing: 8,
            children: [
              for (final macro in Macro.values)
                Expanded(
                  child: _MacroColumn(
                    macro: macro,
                    eaten: eaten.value[macro]!,
                    goal: _goals[macro]!,
                    onChanged: (value) =>
                        eaten.value = {...eaten.value, macro: value},
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton.icon(
              // "Edytuj ręcznie" comes later.
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.night900,
                foregroundColor: const Color(0xFFFFFFFF),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: const Text('Edytuj ręcznie'),
            ),
          ),
        ],
      ),
    );
  }
}

/// A number that will be typed over in place: a dotted underline.
const _editable = TextStyle(
  decoration: TextDecoration.underline,
  decorationStyle: TextDecorationStyle.dotted,
  decorationColor: Color(0x40141833),
  fontFeatures: [FontFeature.tabularFigures()],
);

/// The flame, the calories eaten big and "kcal".
class _Calories extends StatelessWidget {
  const _Calories({required this.eaten});

  final int eaten;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Zjedzone kalorie: $eaten kcal',
    excludeSemantics: true,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8,
      children: [
        const Stack(
          children: [
            Icon(
              Icons.local_fire_department,
              size: 28,
              color: Color(0xFFFDBA74),
            ),
            Icon(
              Icons.local_fire_department_outlined,
              size: 28,
              color: Color(0xFFEA580C),
            ),
          ],
        ),
        DefaultTextStyle.merge(
          style: const TextStyle(
            fontSize: 38,
            height: 1,
            letterSpacing: -0.8,
            color: AppColors.ink,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: 8,
            children: [
              Text(
                '$eaten',
                style: _editable.copyWith(fontWeight: FontWeight.w500),
              ),
              const Text('kcal'),
            ],
          ),
        ),
      ],
    ),
  );
}

/// A macro: its half circle with the grams inside, its name and its goal.
class _MacroColumn extends StatelessWidget {
  const _MacroColumn({
    required this.macro,
    required this.eaten,
    required this.goal,
    required this.onChanged,
  });

  final Macro macro;
  final int eaten;
  final int goal;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      HalfCircleGauge(
        label: '${macro.label}, zjedzone gramy',
        value: eaten,
        max: goal,
        unit: 'g',
        color: macro.color,
        track: macro.soft,
        onChanged: onChanged,
        child: Text(
          '$eaten',
          style: _editable.copyWith(
            fontSize: 18,
            height: 1.25,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        macro.label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
          color: AppColors.ink,
        ),
      ),
      Text(
        'z ${formatWhole(goal)} g',
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.inkMuted,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
      ),
    ],
  );
}
