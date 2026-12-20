import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/wheel/wheel_catch.dart';
import 'package:material_ui/material_ui.dart';

/// A wheel like the iOS Timer's: the values scroll past the band in the
/// middle and the one in the band is picked. Its unit stands beside the
/// values; a finger turns the wheel on the unit as well as on the values.
/// Wheels are laid out by a `WheelRow`, which draws the band.
class Wheel extends StatelessWidget {
  const Wheel({
    super.key,
    required this.flex,
    required this.controller,
    required this.values,
    required this.unit,
    required this.unitWidth,
    required this.label,
    required this.onChanged,
    this.pickOnTap = false,
  });

  /// The share of the row's width the wheel takes.
  final int flex;
  final FixedExtentScrollController controller;

  /// The values as shown, from the top of the wheel down.
  final List<String> values;

  /// The unit of the values, e.g. "kg".
  final String unit;

  /// The width kept for [unit], to the right of the values.
  final double unitWidth;

  /// Names the wheel for screen readers, e.g. "Litry".
  final String label;

  /// Called with the place in [values] of the value picked.
  final ValueChanged<int> onChanged;

  /// Whether a tap on a value turns the wheel to it.
  final bool pickOnTap;

  /// The height of one value, and so of the band.
  static const rowHeight = 28.0;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    child: WheelCatch(
      controller: controller,
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          SizedBox(
            height: rowHeight * 5,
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
              child: LayoutBuilder(
                builder: (context, constraints) =>
                    ListWheelScrollView.useDelegate(
                      controller: controller,
                      itemExtent: rowHeight,
                      diameterRatio: 1.6,
                      perspective: 0.004,
                      // The wheel also lies under the unit, so that a
                      // finger there turns it, yet it is looked at from
                      // over the middle of its values.
                      offAxisFraction: unitWidth / (2 * constraints.maxWidth),
                      physics: const FixedExtentScrollPhysics(),
                      onSelectedItemChanged: onChanged,
                      childDelegate: ListWheelChildBuilderDelegate(
                        childCount: values.length,
                        builder: (context, index) {
                          final value = Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              values[index],
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w600,
                                fontFeatures: [FontFeature.tabularFigures()],
                                color: AppColors.ink,
                              ),
                            ),
                          );
                          return Padding(
                            padding: EdgeInsets.only(right: unitWidth),
                            child: pickOnTap
                                ? GestureDetector(
                                    onTap: () => controller.animateToItem(
                                      index,
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      curve: Curves.easeOutCubic,
                                    ),
                                    child: value,
                                  )
                                : value,
                          );
                        },
                      ),
                    ),
              ),
            ),
          ),
          // Drawn over the wheel; a finger on it goes to the wheel.
          IgnorePointer(
            child: SizedBox(
              width: unitWidth,
              child: Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text(
                  unit,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
