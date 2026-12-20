import 'package:gym_force/features/training/presentation/formatters/session_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/wheel/wheel.dart';
import 'package:gym_force/shared/ui/wheel/wheel_row.dart';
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
  Widget build(BuildContext context) => WheelRow(
    wheels: [
      Wheel(
        flex: 23,
        controller: weights,
        values: [
          for (final kg in weightValues)
            formatWeight(kg, context.l10n.localeName),
        ],
        unit: 'kg',
        unitWidth: 36,
        label: context.l10n.trainingWheelWeight(number),
        onChanged: (index) => onWeightChanged(weightValues[index]),
        pickOnTap: true,
      ),
      Wheel(
        flex: 20,
        controller: reps,
        values: [for (final count in repsValues) '$count'],
        unit: context.l10n.trainingSessionRepsUnit,
        unitWidth: 48,
        label: context.l10n.trainingWheelReps(number),
        onChanged: (index) => onRepsChanged(repsValues[index]),
        pickOnTap: true,
      ),
    ],
  );
}
