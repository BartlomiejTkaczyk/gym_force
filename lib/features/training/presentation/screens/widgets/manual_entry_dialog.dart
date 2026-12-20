import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/presentation/formatters/session_format.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_dialog.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A result of a set: kilograms and repetitions.
typedef SetResult = ({double weightKg, int reps});

/// "Seria [number] – wprowadź ręcznie": the weight and repetitions typed
/// in, starting from [start], with the weight selected on opening.
///
/// Completes with what was typed on "Zapisz", or on the keyboard's done
/// key in the last field; "Anuluj", a tap outside or the back button
/// complete with null. The weight takes 0 to 500 kg with a comma or a dot,
/// the repetitions a whole number from 1 to 100; until both fit, the
/// field turns red and "Zapisz" waits.
Future<SetResult?> showManualEntryDialog(
  BuildContext context, {
  required int number,
  required SetResult start,
  PastSet? lastTime,
}) => showSessionDialog<SetResult>(
  context,
  builder: (context) =>
      _ManualEntryDialog(number: number, start: start, lastTime: lastTime),
);

class _ManualEntryDialog extends HookWidget {
  const _ManualEntryDialog({
    required this.number,
    required this.start,
    required this.lastTime,
  });

  final int number;
  final SetResult start;
  final PastSet? lastTime;

  @override
  Widget build(BuildContext context) {
    final weightText = formatWeight(start.weightKg, context.l10n.localeName);
    final weight = useTextEditingController.fromValue(
      TextEditingValue(
        text: weightText,
        selection: TextSelection(
          baseOffset: 0,
          extentOffset: weightText.length,
        ),
      ),
    );
    final reps = useTextEditingController(text: '${start.reps}');
    useListenable(useMemoized(() => Listenable.merge([weight, reps])));

    final typedWeight = _weightIn(weight.text);
    final typedReps = _repsIn(reps.text);
    final lastTime = this.lastTime;

    void save() {
      if (typedWeight == null || typedReps == null) return;
      Navigator.pop<SetResult>(context, (
        weightKg: typedWeight,
        reps: typedReps,
      ));
    }

    return SessionDialogFrame(
      title: context.l10n.trainingManualTitle(number),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 8,
            children: [
              Expanded(
                child: _Field(
                  label: context.l10n.trainingManualWeight,
                  unit: 'kg',
                  controller: weight,
                  valid: typedWeight != null,
                  decimal: true,
                  autofocus: true,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 14),
                child: ExcludeSemantics(
                  child: Text('×', style: TextStyle(color: AppColors.inkMuted)),
                ),
              ),
              Expanded(
                child: _Field(
                  label: context.l10n.commonReps,
                  unit: context.l10n.trainingSessionRepsUnit,
                  controller: reps,
                  valid: typedReps != null,
                  decimal: false,
                  onDone: save,
                ),
              ),
            ],
          ),
          if (lastTime != null) ...[
            const SizedBox(height: 8),
            Text(
              context.l10n.trainingManualLastResult(
                formatWeight(lastTime.weightKg, context.l10n.localeName),
                lastTime.reps,
              ),
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.inkMuted,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ],
          const SizedBox(height: 20),
          SessionDialogButtons(
            cancelLabel: context.l10n.commonCancel,
            onCancel: () => Navigator.pop(context),
            confirmLabel: context.l10n.commonSave,
            onConfirm: typedWeight == null || typedReps == null ? null : save,
          ),
        ],
      ),
    );
  }

  /// "82,5" or "82.5" → 82.5; null for anything but 0 to 500.
  static double? _weightIn(String text) {
    final value = double.tryParse(text.trim().replaceAll(',', '.'));
    if (value == null || value < 0 || value > 500) return null;
    return value;
  }

  /// A whole number from 1 to 100, or null.
  static int? _repsIn(String text) {
    final value = int.tryParse(text.trim());
    if (value == null || value < 1 || value > 100) return null;
    return value;
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.unit,
    required this.controller,
    required this.valid,
    required this.decimal,
    this.autofocus = false,
    this.onDone,
  });

  final String label;
  final String unit;
  final TextEditingController controller;
  final bool valid;
  final bool decimal;
  final bool autofocus;

  /// Called on the keyboard's done key; null moves on to the next field.
  final VoidCallback? onDone;

  static OutlineInputBorder _border(Color color, double width) =>
      OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 4,
    children: [
      ExcludeSemantics(
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.inkMuted,
          ),
        ),
      ),
      Semantics(
        label: label,
        child: TextField(
          controller: controller,
          autofocus: autofocus,
          keyboardType: TextInputType.numberWithOptions(decimal: decimal),
          textInputAction: onDone == null
              ? TextInputAction.next
              : TextInputAction.done,
          onSubmitted: onDone == null ? null : (_) => onDone!(),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: const Color(0xFFFFFFFF),
            contentPadding: const EdgeInsets.fromLTRB(12, 13, 4, 13),
            suffixText: unit,
            suffixStyle: const TextStyle(
              fontSize: 14,
              color: AppColors.inkMuted,
            ),
            enabledBorder: _border(
              valid ? const Color(0x26292B26) : AppColors.danger,
              valid ? 1 : 2,
            ),
            focusedBorder: _border(
              valid ? AppColors.brand600 : AppColors.danger,
              2,
            ),
          ),
        ),
      ),
    ],
  );
}
