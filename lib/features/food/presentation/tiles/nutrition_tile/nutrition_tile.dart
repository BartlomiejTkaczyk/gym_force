import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/food/domain/entities/day_nutrition.dart';
import 'package:gym_force/features/food/domain/entities/nutrition_amounts.dart';
import 'package:gym_force/features/food/presentation/formatters/food_day_format.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/flame_mark.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/half_circle_gauge.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/macro_amounts.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/nutrition_colors.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/nutrition_edit_dialog.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/plate.dart';
import 'package:gym_force/features/food/presentation/view_models/day_nutrition_view_model.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Kalorie i makro: how much the user has eaten today against the goal. On
/// top the plate with the calories around its rim and the macros' portions
/// on it, then the calories eaten; under a line a half circle per macro with
/// the grams inside. Every number can be set by dragging its dot; it is
/// stored when the dot is let go. "Goals met" sets all four to
/// their goals, with "Undo" to take it back; "Edit by hand" types all
/// four in at once.
///
/// Typing a number in place comes later.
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
          SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
        );
      }
    }

    return TileCard(
      icon: Icons.local_fire_department_outlined,
      title: context.l10n.foodNutritionTileTitle,
      child: switch (nutrition) {
        AsyncData(:final value) => _Nutrition(value, onChanged: change),
        AsyncError() => Text(
          context.l10n.foodNutritionLoadFailed,
          style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
        _ => const SizedBox(height: 96),
      },
    );
  }
}

/// Gives what was eaten after a change, from what was eaten before it.
typedef _EatenChange = NutritionAmounts Function(NutritionAmounts eaten);

/// The plate, the calories, the macros, "Goals met" and "Edit by
/// hand".
class _Nutrition extends HookWidget {
  const _Nutrition(this.day, {required this.onChanged});

  final DayNutrition day;

  /// Called with the change once a dot is let go, "Goals met" is
  /// tapped or "Edit by hand" is saved. It is applied to what is stored then, not to what was last
  /// drawn, so two changes in a row both count.
  final ValueChanged<_EatenChange> onChanged;

  @override
  Widget build(BuildContext context) {
    // What a dot is being dragged to; stored when it is let go.
    final draft = useState<NutritionAmounts?>(null);
    final eaten = draft.value ?? day.eaten;
    final goal = day.goal;
    final l10n = context.l10n;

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
          l10n.foodGoalOf(
            '${formatWhole(goal.caloriesKcal, l10n.localeName)} kcal',
          ),
          style: const TextStyle(
            fontSize: 15,
            color: AppColors.inkSubtle,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 20),
        const Divider(height: 1, thickness: 1, color: Color(0x1A292B26)),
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
        _MetButton(
          // Once everything is at its goal there is nothing left to set.
          onPressed: day.eaten == goal
              ? null
              : () {
                  final before = day.eaten;
                  keep((_) => goal);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.foodNutritionGoalSet),
                        action: SnackBarAction(
                          label: l10n.commonUndo,
                          onPressed: () {
                            if (context.mounted) onChanged((_) => before);
                          },
                        ),
                      ),
                    );
                },
        ),
        const SizedBox(height: 8),
        _TileButton(
          icon: Icons.edit_outlined,
          label: l10n.foodNutritionEditButton,
          style: _editStyle,
          onPressed: () async {
            final typed = await showNutritionEditDialog(context, day: day);
            if (typed == null || !context.mounted) return;
            keep((_) => typed);
          },
        ),
      ],
    );
  }
}

const _buttonShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(16)),
);

// The button styles are getters, not final variables: a hot reload keeps
// the value of a final top-level variable, so a change to it would show
// only after a hot restart.

/// "Goals met" over the flame: white words on a clear button, the
/// orange is drawn by [_MetButton] behind it.
ButtonStyle get _metStyle => FilledButton.styleFrom(
  backgroundColor: const Color(0x00000000),
  foregroundColor: const Color(0xFFFFFFFF),
  disabledBackgroundColor: const Color(0x00000000),
  disabledForegroundColor: AppColors.brand700.withValues(alpha: 0.55),
  shadowColor: const Color(0x00000000),
  elevation: 0,
  shape: _buttonShape,
  textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
);

/// The orange of "Goals met", like the calories' flame: lighter at
/// the top, deeper at the bottom.
const _flame = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFFCC5F25), Color(0xFFA94818)],
);

/// A thin light along the top edge of "Goals met".
const _sheen = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0x38FFFFFF), Color(0x00FFFFFF)],
  stops: [0, 0.05],
);

/// "Goals met" once everything is at its goal: flat pale orange.
const _spentColor = Color(0xFFF4E1D3);

/// "Goals met": a full orange button with a warm shadow, as wide as
/// the tile. Pressed, it sinks a little and its shadow tightens; without
/// [onPressed] it is flat and faded.
class _MetButton extends HookWidget {
  const _MetButton({required this.onPressed});

  final VoidCallback? onPressed;

  static const _radius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    final states = useMemoized(WidgetStatesController.new);
    useEffect(() => states.dispose, [states]);
    final pressed = useListenableSelector(
      states,
      () => states.value.contains(WidgetState.pressed),
    );
    final enabled = onPressed != null;
    final sinks =
        enabled && pressed && !MediaQuery.disableAnimationsOf(context);

    return AnimatedScale(
      scale: sinks ? 0.98 : 1,
      duration: const Duration(milliseconds: 120),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          borderRadius: _radius,
          gradient: enabled ? _flame : null,
          color: enabled ? null : _spentColor,
          boxShadow: [
            BoxShadow(
              color: enabled
                  ? const Color(0xBFA94818)
                  : const Color(0x00A94818),
              offset: Offset(0, sinks ? 3 : 8),
              blurRadius: sinks ? 8 : 18,
              spreadRadius: sinks ? -4 : -8,
            ),
          ],
        ),
        foregroundDecoration: enabled
            ? const BoxDecoration(borderRadius: _radius, gradient: _sheen)
            : null,
        child: FilledButton.icon(
          statesController: states,
          onPressed: onPressed,
          style: _metStyle,
          icon: const Icon(Icons.done_all_rounded, size: 18),
          label: Text(context.l10n.foodNutritionMetButton),
        ),
      ),
    );
  }
}

/// "Edit by hand".
ButtonStyle get _editStyle => FilledButton.styleFrom(
  backgroundColor: AppColors.night900,
  foregroundColor: const Color(0xFFFFFFFF),
  shape: _buttonShape,
  textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
);

/// A button as wide as the tile.
class _TileButton extends StatelessWidget {
  const _TileButton({
    required this.icon,
    required this.label,
    required this.style,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final ButtonStyle style;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 48,
    child: FilledButton.icon(
      onPressed: onPressed,
      style: style,
      icon: Icon(icon, size: 18),
      label: Text(label),
    ),
  );
}

/// A number that will be typed over in place: a dotted underline.
const _editable = TextStyle(
  decoration: TextDecoration.underline,
  decorationStyle: TextDecorationStyle.dotted,
  decorationColor: Color(0x40292B26),
  fontFeatures: [FontFeature.tabularFigures()],
);

/// The flame, the calories eaten big and "kcal".
class _Calories extends StatelessWidget {
  const _Calories({required this.eaten});

  final int eaten;

  @override
  Widget build(BuildContext context) {
    final shown = formatWhole(eaten, context.l10n.localeName);
    return Semantics(
      label: context.l10n.foodCaloriesEaten('$shown kcal'),
      excludeSemantics: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          const FlameMark(size: 28),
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
                  shown,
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
        label: context.l10n.foodMacroEatenLabel(macro.label(context.l10n)),
        value: eaten,
        max: goal,
        unit: 'g',
        color: macro.color,
        track: macro.soft,
        onChanged: onChanged,
        onChangeEnd: onChangeEnd,
        child: Text(
          formatWhole(eaten, context.l10n.localeName),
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
        macro.label(context.l10n),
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
        context.l10n.foodGoalOf(
          '${formatWhole(goal, context.l10n.localeName)} g',
        ),
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.inkMuted,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
      ),
    ],
  );
}
