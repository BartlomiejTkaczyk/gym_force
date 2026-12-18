import 'package:gym_force/features/training/presentation/formatters/session_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The two wheels a set's result is picked on, kilograms and repetitions,
/// sharing the band the picked values sit in.
class ResultWheels extends StatelessWidget {
  const ResultWheels({
    super.key,
    required this.number,
    required this.weights,
    required this.reps,
    required this.onWeightChanged,
    required this.onRepsChanged,
  });

  /// The set's number, for what the wheels are read out as.
  final int number;
  final FixedExtentScrollController weights;
  final FixedExtentScrollController reps;
  final ValueChanged<double> onWeightChanged;
  final ValueChanged<int> onRepsChanged;

  /// 0 to 200 kg in steps of 2.5 kg.
  static final weightValues = [for (var i = 0; i <= 80; i++) i * 2.5];

  /// 1 to 40 repetitions.
  static final repsValues = [for (var i = 1; i <= 40; i++) i];

  /// The place of the value nearest to [value] in [values]; a result typed
  /// in by hand may fall between them, e.g. 83 kg.
  static int nearestIndex<T extends num>(List<T> values, num value) {
    var best = 0;
    for (final (index, item) in values.indexed) {
      if ((item - value).abs() < (values[best] - value).abs()) best = index;
    }
    return best;
  }

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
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
            flex: 23,
            child: _Wheel(
              controller: weights,
              labels: [
                for (final kg in weightValues)
                  formatWeight(kg, context.l10n.localeName),
              ],
              unit: 'kg',
              unitWidth: 36,
              label: context.l10n.trainingWheelWeight(number),
              onChanged: (index) => onWeightChanged(weightValues[index]),
            ),
          ),
          Expanded(
            flex: 20,
            child: _Wheel(
              controller: reps,
              labels: [for (final count in repsValues) '$count'],
              unit: context.l10n.trainingSessionRepsUnit,
              unitWidth: 48,
              label: context.l10n.trainingWheelReps(number),
              onChanged: (index) => onRepsChanged(repsValues[index]),
            ),
          ),
        ],
      ),
    ],
  );
}

/// A wheel like the iOS Timer's: the values scroll past the band in the
/// middle and the one in the band is picked.
class _Wheel extends StatelessWidget {
  const _Wheel({
    required this.controller,
    required this.labels,
    required this.unit,
    required this.unitWidth,
    required this.label,
    required this.onChanged,
  });

  final FixedExtentScrollController controller;
  final List<String> labels;
  final String unit;
  final double unitWidth;
  final String label;

  /// Called with the place of the value picked.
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
                onSelectedItemChanged: onChanged,
                childDelegate: ListWheelChildBuilderDelegate(
                  childCount: labels.length,
                  builder: (context, index) => GestureDetector(
                    onTap: () => controller.animateToItem(
                      index,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOutCubic,
                    ),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        labels[index],
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                          fontFeatures: [FontFeature.tabularFigures()],
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ),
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
              maxLines: 1,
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
