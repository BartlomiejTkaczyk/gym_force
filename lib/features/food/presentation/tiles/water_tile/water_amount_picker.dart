import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:gym_force/shared/ui/wheel/wheel.dart';
import 'package:gym_force/shared/ui/wheel/wheel_row.dart';
import 'package:material_ui/material_ui.dart';

/// Any amount of water to add: picked on two wheels, litres and millilitres,
/// then "Dodaj" adds it and turns both wheels back to zero.
class WaterAmountPicker extends HookWidget {
  const WaterAmountPicker({super.key, required this.onAdded});

  /// Called with the amount picked, in millilitres.
  final ValueChanged<int> onAdded;

  static const _liters = [0, 1, 2, 3];
  static final _milliliters = [for (var i = 0; i < 20; i++) i * 50];

  @override
  Widget build(BuildContext context) {
    final litersWheel = useFixedExtentScrollController();
    final millilitersWheel = useFixedExtentScrollController();
    final liters = useState(0);
    final milliliters = useState(0);
    final picked = liters.value * 1000 + milliliters.value;

    void add() {
      if (picked == 0) return;
      onAdded(picked);
      for (final wheel in [litersWheel, millilitersWheel]) {
        wheel.animateToItem(
          0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
        );
      }
    }

    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: Semantics(
            container: true,
            label: context.l10n.foodWaterAddLabel,
            child: WheelRow(
              wheels: [
                Wheel(
                  flex: 10,
                  controller: litersWheel,
                  values: [
                    for (final value in _liters)
                      formatWhole(value, context.l10n.localeName),
                  ],
                  unit: 'l',
                  unitWidth: 24,
                  label: context.l10n.foodWaterLiters,
                  onChanged: (index) => liters.value = _liters[index],
                ),
                Wheel(
                  flex: 13,
                  controller: millilitersWheel,
                  values: [
                    for (final value in _milliliters)
                      formatWhole(value, context.l10n.localeName),
                  ],
                  unit: 'ml',
                  unitWidth: 44,
                  label: context.l10n.foodWaterMilliliters,
                  onChanged: (index) => milliliters.value = _milliliters[index],
                ),
              ],
            ),
          ),
        ),
        _AddButton(onPressed: picked == 0 ? null : add),
      ],
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    duration: const Duration(milliseconds: 200),
    opacity: onPressed == null ? 0.35 : 1,
    // As wide as its word needs, which is longer in some languages.
    child: ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: 120,
        minHeight: 48,
        maxHeight: 48,
      ),
      child: FilledButton.icon(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.night900,
          disabledBackgroundColor: AppColors.night900,
          foregroundColor: const Color(0xFFFFFFFF),
          disabledForegroundColor: const Color(0xFFFFFFFF),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        icon: const Icon(Icons.add, size: 18),
        label: Text(context.l10n.commonAdd),
      ),
    ),
  );
}
