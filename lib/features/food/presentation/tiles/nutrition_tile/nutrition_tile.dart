import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_nutrition.dart';
import 'package:health_force_mockup/features/food/domain/entities/nutrition_amounts.dart';
import 'package:health_force_mockup/features/food/presentation/formatters/food_day_format.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/half_circle_gauge.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/nutrition_colors.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/plate.dart';
import 'package:health_force_mockup/features/food/presentation/view_models/day_nutrition_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Kalorie i makro: how much the user has eaten today against the goal. On
/// top the plate with the calories around its rim and the macros' portions
/// on it, then the calories eaten; under a line a half circle per macro with
/// the grams inside. Every number can be set by dragging its dot; it is
/// stored when the dot is let go.
///
/// Typing the numbers in and "Edytuj ręcznie" come later.
class NutritionTile extends ConsumerWidget {
  const NutritionTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final nutrition = ref.watch(dayNutritionViewModelProvider(today));

    Future<void> change(_EatenChange change) async {
      final result = await ref
          .read(dayNutritionViewModelProvider(today).notifier)
          .changeEaten(change);
      if (result is Err && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
        );
      }
    }

    return TileCard(
      icon: Icons.local_fire_department_outlined,
      title: 'Kalorie i makro',
      child: switch (nutrition) {
        AsyncData(:final value) => _Nutrition(value, onChanged: change),
        AsyncError() => const Text(
          'Nie udało się wczytać kalorii i makroskładników.',
          style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
        _ => const SizedBox(height: 96),
      },
    );
  }
}

/// Gives what was eaten after a change, from what was eaten before it.
typedef _EatenChange = NutritionAmounts Function(NutritionAmounts eaten);

/// The plate, the calories, the macros and "Edytuj ręcznie".
class _Nutrition extends HookWidget {
  const _Nutrition(this.day, {required this.onChanged});

  final DayNutrition day;

  /// Called with the change once a dot is let go. It is applied to what is
  /// stored then, not to what was last drawn, so two changes in a row both
  /// count.
  final ValueChanged<_EatenChange> onChanged;

  @override
  Widget build(BuildContext context) {
    // What a dot is being dragged to; stored when it is let go.
    final draft = useState<NutritionAmounts?>(null);
    final eaten = draft.value ?? day.eaten;
    final goal = day.goal;

    void keep(_EatenChange change) {
      draft.value = null;
      onChanged(change);
    }

    return Column(
      children: [
        Plate(
          caloriesEaten: eaten.caloriesKcal,
          caloriesGoal: goal.caloriesKcal,
          macroShares: {
            for (final macro in Macro.values)
              macro: goal.gramsOf(macro) > 0
                  ? eaten.gramsOf(macro) / goal.gramsOf(macro)
                  : 0,
          },
          onCaloriesChanged: (kcal) =>
              draft.value = eaten.copyWith(caloriesKcal: kcal),
          onCaloriesChangeEnd: (kcal) =>
              keep((stored) => stored.copyWith(caloriesKcal: kcal)),
        ),
        const SizedBox(height: 8),
        _Calories(eaten: eaten.caloriesKcal),
        const SizedBox(height: 8),
        Text(
          'z ${formatWhole(goal.caloriesKcal)} kcal',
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
                  eaten: eaten.gramsOf(macro),
                  goal: goal.gramsOf(macro),
                  onChanged: (grams) =>
                      draft.value = eaten.withGrams(macro, grams),
                  onChangeEnd: (grams) =>
                      keep((stored) => stored.withGrams(macro, grams)),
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
    );
  }
}

/// The grams of each macro, looked up by the Tile's [Macro].
extension on NutritionAmounts {
  int gramsOf(Macro macro) => switch (macro) {
    Macro.protein => proteinGrams,
    Macro.fat => fatGrams,
    Macro.carbs => carbsGrams,
  };

  NutritionAmounts withGrams(Macro macro, int grams) => switch (macro) {
    Macro.protein => copyWith(proteinGrams: grams),
    Macro.fat => copyWith(fatGrams: grams),
    Macro.carbs => copyWith(carbsGrams: grams),
  };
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
    required this.onChangeEnd,
  });

  final Macro macro;
  final int eaten;
  final int goal;
  final ValueChanged<int> onChanged;
  final ValueChanged<int> onChangeEnd;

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
        onChangeEnd: onChangeEnd,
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
