import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/presentation/formatters/session_format.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/manual_entry_dialog.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/result_wheels.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/step_panel.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/emphasized_spans.dart';
import 'package:material_ui/material_ui.dart';

/// The result of the set to do: kilograms and repetitions picked on the
/// wheels, then "Zapisz"; or "Wprowadź ręcznie" to type them in instead.
/// Shown at the bottom of "Dzisiaj".
class SetEntry extends HookWidget {
  const SetEntry({
    super.key,
    required this.number,
    required this.count,
    required this.start,
    required this.lastTime,
    required this.onSaved,
  });

  final int number;

  /// How many sets the exercise has.
  final int count;

  /// Where the wheels start.
  final SetResult start;

  /// The same set last time; null when there was none.
  final PastSet? lastTime;
  final ValueChanged<SetResult> onSaved;

  static const _buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
  );

  @override
  Widget build(BuildContext context) {
    final weights = useFixedExtentScrollController(
      initialItem: ResultWheels.nearestIndex(
        ResultWheels.weightValues,
        start.weightKg,
      ),
    );
    final reps = useFixedExtentScrollController(
      initialItem: ResultWheels.nearestIndex(
        ResultWheels.repsValues,
        start.reps,
      ),
    );
    final weightKg = useState(ResultWheels.weightValues[weights.initialItem]);
    final repCount = useState(ResultWheels.repsValues[reps.initialItem]);
    final lastTime = this.lastTime;
    final heading = context.l10n.trainingSessionSet(number);

    Future<void> typeIn() async {
      final typed = await showManualEntryDialog(
        context,
        number: number,
        start: (weightKg: weightKg.value, reps: repCount.value),
        lastTime: lastTime,
      );
      if (typed != null) onSaved(typed);
    }

    return StepPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: emphasizedSpans(
                      context.l10n.trainingSessionSetOf(heading, count),
                      heading,
                      const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
              if (lastTime != null)
                Expanded(
                  child: Text(
                    context.l10n.trainingSessionPreviousResult(
                      formatResult(
                        lastTime.weightKg,
                        lastTime.reps,
                        context.l10n.localeName,
                      ),
                    ),
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.inkMuted,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 240),
              child: ResultWheels(
                number: number,
                weights: weights,
                reps: reps,
                onWeightChanged: (kg) => weightKg.value = kg,
                onRepsChanged: (count) => repCount.value = count,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: FilledButton(
                    onPressed: typeIn,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFFFFFFF),
                      foregroundColor: AppColors.brand600,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      shape: _buttonShape.copyWith(
                        side: const BorderSide(color: Color(0x1A292B26)),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: Text(
                      context.l10n.trainingManualButton,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: FilledButton.icon(
                    onPressed: () => onSaved((
                      weightKg: weightKg.value,
                      reps: repCount.value,
                    )),
                    icon: const Icon(Icons.check, size: 18),
                    label: Text(context.l10n.commonSave),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.night900,
                      foregroundColor: const Color(0xFFFFFFFF),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      shape: _buttonShape,
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
