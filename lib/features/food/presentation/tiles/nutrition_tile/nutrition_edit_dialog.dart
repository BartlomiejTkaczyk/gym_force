import 'dart:ui';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/food/domain/entities/day_nutrition.dart';
import 'package:gym_force/features/food/domain/entities/nutrition_amounts.dart';
import 'package:gym_force/features/food/presentation/formatters/food_day_format.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/flame_mark.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/macro_amounts.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/nutrition_colors.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// "Edit by hand": the calories and the grams of each macro eaten on
/// [day], typed in at once, with the calories selected on opening.
///
/// Completes with what was typed on "Save", or on the keyboard's done
/// key in the last field. "Cancel", a tap outside or the back button
/// complete with null. A field holding anything but a whole number up to
/// its maximum turns red and "Save" waits.
Future<NutritionAmounts?> showNutritionEditDialog(
  BuildContext context, {
  required DayNutrition day,
}) => showGeneralDialog<NutritionAmounts>(
  context: context,
  barrierDismissible: true,
  barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
  barrierColor: AppColors.night900.withValues(alpha: 0.25),
  transitionDuration: const Duration(milliseconds: 250),
  pageBuilder: (context, animation, secondaryAnimation) =>
      _NutritionEditDialog(day: day),
  transitionBuilder: (context, animation, secondaryAnimation, child) {
    final eased = animation.drive(
      CurveTween(curve: const Cubic(0.32, 0.72, 0, 1)),
    );
    return Stack(
      children: [
        // The screen behind, blurred.
        Positioned.fill(
          child: IgnorePointer(
            child: FadeTransition(
              opacity: animation,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
        FadeTransition(
          opacity: eased,
          child: ScaleTransition(
            scale: eased.drive(Tween(begin: 0.94, end: 1)),
            child: child,
          ),
        ),
      ],
    );
  },
);

class _NutritionEditDialog extends HookWidget {
  const _NutritionEditDialog({required this.day});

  final DayNutrition day;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final DayNutrition(:eaten, :goal) = day;
    final calories = useTextEditingController.fromValue(
      _allSelected('${eaten.caloriesKcal}'),
    );
    final protein = useTextEditingController(text: '${eaten.proteinGrams}');
    final fat = useTextEditingController(text: '${eaten.fatGrams}');
    final carbs = useTextEditingController(text: '${eaten.carbsGrams}');
    final grams = {Macro.protein: protein, Macro.fat: fat, Macro.carbs: carbs};
    useListenable(
      useMemoized(() => Listenable.merge([calories, protein, fat, carbs])),
    );

    final kcal = _amountIn(calories.text, DayNutrition.maxKcal);
    final typedGrams = {
      for (final macro in Macro.values)
        macro: _amountIn(grams[macro]!.text, DayNutrition.maxGrams),
    };
    final typed = kcal == null || typedGrams.containsValue(null)
        ? null
        : NutritionAmounts(
            caloriesKcal: kcal,
            proteinGrams: typedGrams[Macro.protein]!,
            carbsGrams: typedGrams[Macro.carbs]!,
            fatGrams: typedGrams[Macro.fat]!,
          );

    void save() {
      if (typed != null) Navigator.pop(context, typed);
    }

    return Dialog(
      backgroundColor: const Color(0xFFFFFEFA),
      surfaceTintColor: const Color(0x00000000),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(28)),
        side: BorderSide(color: Color(0xFFDEDFD6)),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 330),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.foodNutritionEditButton,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                    color: AppColors.ink,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.foodNutritionEditSubtitle,
                style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
              ),
              const SizedBox(height: 12),
              _AmountRow(
                mark: const FlameMark(size: 16),
                label: l10n.foodCalories,
                unit: 'kcal',
                typed: kcal,
                goal: goal.caloriesKcal,
                max: DayNutrition.maxKcal,
                color: CaloriesColors.ring,
                soft: CaloriesColors.soft,
                controller: calories,
                autofocus: true,
              ),
              for (final macro in Macro.values) ...[
                const SizedBox(height: 8),
                _AmountRow(
                  mark: _Dot(color: macro.color),
                  label: macro.label(l10n),
                  unit: 'g',
                  typed: typedGrams[macro],
                  goal: goal.gramsOf(macro),
                  max: DayNutrition.maxGrams,
                  color: macro.color,
                  soft: macro.soft,
                  controller: grams[macro]!,
                  last: macro == Macro.values.last,
                  onDone: save,
                ),
              ],
              const SizedBox(height: 20),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: _DialogButton(
                      label: l10n.commonCancel,
                      style: _cancelStyle,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Expanded(
                    child: _DialogButton(
                      label: l10n.commonSave,
                      style: _saveStyle,
                      onPressed: typed == null ? null : save,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// [text] with all of it selected, so typing replaces it.
TextEditingValue _allSelected(String text) => TextEditingValue(
  text: text,
  selection: TextSelection(baseOffset: 0, extentOffset: text.length),
);

/// The whole number in [text], from 0 to [max]; null for anything else.
int? _amountIn(String text, int max) {
  final trimmed = text.trim();
  if (!RegExp(r'^\d+$').hasMatch(trimmed)) return null;
  final amount = int.tryParse(trimmed);
  return amount != null && amount <= max ? amount : null;
}

/// One amount: its mark and name, a bar filled towards its goal as typed,
/// the goal, and the field.
class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.mark,
    required this.label,
    required this.unit,
    required this.typed,
    required this.goal,
    required this.max,
    required this.color,
    required this.soft,
    required this.controller,
    this.autofocus = false,
    this.last = false,
    this.onDone,
  });

  final Widget mark;
  final String label;
  final String unit;

  /// The amount typed; null while the field holds no valid amount.
  final int? typed;
  final int goal;
  final int max;
  final Color color;
  final Color soft;
  final TextEditingController controller;
  final bool autofocus;

  /// Whether this is the last field: its done key calls [onDone].
  final bool last;
  final VoidCallback? onDone;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final typed = this.typed;
    final share = typed == null || goal <= 0
        ? 0.0
        : (typed / goal).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
      decoration: BoxDecoration(
        color: const Color(0x08292B26),
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        border: Border.all(color: const Color(0x0F292B26)),
      ),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 6,
                  children: [
                    mark,
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ExcludeSemantics(
                  child: Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: _Bar(share: share, color: color, soft: soft),
                      ),
                      Text(
                        l10n.foodNutritionEditGoal(
                          formatWhole(goal, l10n.localeName),
                        ),
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.inkMuted,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _AmountField(
            controller: controller,
            label: l10n.foodNutritionEditFieldLabel(
              label,
              '${formatWhole(goal, l10n.localeName)} $unit',
            ),
            unit: unit,
            max: max,
            valid: typed != null,
            autofocus: autofocus,
            last: last,
            onDone: onDone,
          ),
        ],
      ),
    );
  }
}

/// A thin bar on [soft], filled with [color] as far as [share] (0–1).
class _Bar extends StatelessWidget {
  const _Bar({required this.share, required this.color, required this.soft});

  final double share;
  final Color color;
  final Color soft;

  static const _round = BorderRadius.all(Radius.circular(2));

  @override
  Widget build(BuildContext context) => Container(
    height: 4,
    alignment: Alignment.centerLeft,
    decoration: BoxDecoration(color: soft, borderRadius: _round),
    child: AnimatedFractionallySizedBox(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      widthFactor: share,
      // The bar's full height; the box above only sets its most.
      heightFactor: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, borderRadius: _round),
      ),
    ),
  );
}

/// The field an amount is typed in, with its unit after it. Red while it
/// holds no valid amount.
class _AmountField extends HookWidget {
  const _AmountField({
    required this.controller,
    required this.label,
    required this.unit,
    required this.max,
    required this.valid,
    required this.autofocus,
    required this.last,
    required this.onDone,
  });

  final TextEditingController controller;

  /// Names the field for screen readers.
  final String label;
  final String unit;
  final int max;
  final bool valid;
  final bool autofocus;
  final bool last;
  final VoidCallback? onDone;

  @override
  Widget build(BuildContext context) {
    final focusNode = useFocusNode();
    final focused = useListenableSelector(focusNode, () => focusNode.hasFocus);
    final ring = !valid
        ? AppColors.dangerInk
        : focused
        ? AppColors.brand600
        : null;

    return Container(
      width: 120,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        border: Border.all(color: const Color(0x26292B26)),
      ),
      // Drawn over the box, so the text does not move when it shows.
      foregroundDecoration: ring == null
          ? null
          : BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              border: Border.all(color: ring, width: 2),
            ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Semantics(
                label: label,
                hint: valid
                    ? null
                    : context.l10n.foodNutritionEditWholeHint(
                        formatWhole(max, context.l10n.localeName),
                      ),
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  autofocus: autofocus,
                  keyboardType: TextInputType.number,
                  textInputAction: last
                      ? TextInputAction.done
                      : TextInputAction.next,
                  onSubmitted: last ? (_) => onDone?.call() : null,
                  textAlign: TextAlign.right,
                  cursorColor: AppColors.brand600,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.4,
                    color: AppColors.ink,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                  decoration: const InputDecoration.collapsed(hintText: null),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 44,
            child: Padding(
              padding: const EdgeInsets.only(left: 6),
              child: ExcludeSemantics(
                child: Text(
                  unit,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The small round mark of a macro, in its colour.
class _Dot extends StatelessWidget {
  const _Dot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 10,
    height: 10,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

const _buttonShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(16)),
);

final _cancelStyle = FilledButton.styleFrom(
  backgroundColor: const Color(0xFFFFFFFF),
  foregroundColor: AppColors.ink,
  side: const BorderSide(color: Color(0x1A292B26)),
  shape: _buttonShape,
  textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
);

final _saveStyle =
    FilledButton.styleFrom(
      backgroundColor: AppColors.night900,
      foregroundColor: const Color(0xFFFFFFFF),
      disabledBackgroundColor: AppColors.night900.withValues(alpha: 0.4),
      disabledForegroundColor: const Color(0xFFFFFFFF),
      shadowColor: AppColors.night900,
      shape: _buttonShape,
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    ).copyWith(
      elevation: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled) ? 0 : 3,
      ),
    );

class _DialogButton extends StatelessWidget {
  const _DialogButton({
    required this.label,
    required this.style,
    required this.onPressed,
  });

  final String label;
  final ButtonStyle style;

  /// Null makes the button disabled.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: FilledButton(onPressed: onPressed, style: style, child: Text(label)),
  );
}
