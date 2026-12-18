import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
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
            child: Stack(
              alignment: Alignment.center,
              children: [
                // The band the picked values sit in, shared by both wheels.
                Container(
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Color(0x0F292B26),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 10,
                      child: _Wheel(
                        controller: litersWheel,
                        values: _liters,
                        unit: 'l',
                        unitWidth: 24,
                        label: context.l10n.foodWaterLiters,
                        onChanged: (value) => liters.value = value,
                      ),
                    ),
                    Expanded(
                      flex: 13,
                      child: _Wheel(
                        controller: millilitersWheel,
                        values: _milliliters,
                        unit: 'ml',
                        unitWidth: 44,
                        label: context.l10n.foodWaterMilliliters,
                        onChanged: (value) => milliliters.value = value,
                      ),
                    ),
                  ],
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

/// A wheel like the iOS Timer's: the values scroll past the band in the
/// middle and the one in the band is picked.
class _Wheel extends StatelessWidget {
  const _Wheel({
    required this.controller,
    required this.values,
    required this.unit,
    required this.unitWidth,
    required this.label,
    required this.onChanged,
  });

  final FixedExtentScrollController controller;
  final List<int> values;
  final String unit;
  final double unitWidth;
  final String label;
  final ValueChanged<int> onChanged;

  static const _row = 28.0;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    child: Row(
      children: [
        Expanded(
          child: SizedBox(
            height: _row * 5,
            child: ShaderMask(
              // Fades the values out towards the top and bottom.
              shaderCallback: (bounds) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x00000000),
                  Color(0xFF000000),
                  Color(0xFF000000),
                  Color(0x00000000),
                ],
                stops: [0, 0.3, 0.7, 1],
              ).createShader(bounds),
              child: ListWheelScrollView.useDelegate(
                controller: controller,
                itemExtent: _row,
                diameterRatio: 1.6,
                perspective: 0.004,
                physics: const FixedExtentScrollPhysics(),
                onSelectedItemChanged: (index) => onChanged(values[index]),
                childDelegate: ListWheelChildListDelegate(
                  children: [
                    for (final value in values)
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          formatWhole(value, context.l10n.localeName),
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            fontFeatures: [FontFeature.tabularFigures()],
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          width: unitWidth,
          child: Padding(
            padding: const EdgeInsets.only(left: 6),
            child: Text(
              unit,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.inkMuted,
              ),
            ),
          ),
        ),
      ],
    ),
  );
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
