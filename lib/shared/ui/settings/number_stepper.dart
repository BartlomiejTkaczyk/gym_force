import 'package:gym_force/core/values/stepped_range.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// − and + buttons around a value. Each tap changes the value by one step of
/// [range]; at the end of the range the button is disabled.
class NumberStepper extends StatelessWidget {
  const NumberStepper({
    super.key,
    required this.label,
    required this.value,
    required this.range,
    required this.format,
    required this.onChanged,
  });

  /// Names the value for screen readers, e.g. "Cel snu".
  final String label;
  final int value;
  final SteppedRange range;

  /// The value as shown, e.g. "8 h".
  final String Function(int value) format;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: const Color(0xB3FFFFFF),
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      border: Border.all(color: const Color(0x1A292B26)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 2,
      children: [
        _StepButton(
          icon: Icons.remove,
          semanticLabel: context.l10n.commonStepperLess(label),
          onTap: range.canDecrease(value)
              ? () => onChanged(range.clamp(value - range.step))
              : null,
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 64, maxWidth: 120),
          child: Semantics(
            label: label,
            liveRegion: true,
            child: Text(
              format(value),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                fontFeatures: [FontFeature.tabularFigures()],
                color: AppColors.ink,
              ),
            ),
          ),
        ),
        _StepButton(
          icon: Icons.add,
          semanticLabel: context.l10n.commonStepperMore(label),
          onTap: range.canIncrease(value)
              ? () => onChanged(range.clamp(value + range.step))
              : null,
        ),
      ],
    ),
  );
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final String semanticLabel;

  /// Null disables the button.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    enabled: onTap != null,
    label: semanticLabel,
    // Leaving out what is below takes its tap away from screen readers too.
    excludeSemantics: true,
    onTap: onTap,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox.square(
        dimension: 32,
        child: Icon(
          icon,
          size: 18,
          color: AppColors.ink.withValues(alpha: onTap == null ? 0.3 : 1),
        ),
      ),
    ),
  );
}
