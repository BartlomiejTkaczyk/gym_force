import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A series of a chart as a chip in its legend: a dot of its [color] and
/// its [name], with an optional [value] after it. Tapping it brings the
/// series forward.
class LegendChip extends StatelessWidget {
  const LegendChip({
    super.key,
    required this.color,
    required this.name,
    this.value,
    required this.chosen,
    required this.dimmed,
    required this.onTap,
  });

  final Color color;
  final String name;
  final String? value;

  /// Whether this series is the one brought forward.
  final bool chosen;

  /// Whether another series is brought forward.
  final bool dimmed;
  final VoidCallback onTap;

  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final value = this.value;

    return Semantics(
      button: true,
      selected: chosen,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedOpacity(
          duration: _duration,
          opacity: dimmed ? 0.5 : 1,
          child: AnimatedContainer(
            duration: _duration,
            padding: const EdgeInsets.fromLTRB(9, 5, 11, 5),
            decoration: BoxDecoration(
              color: chosen ? const Color(0xFFFFFFFF) : const Color(0x8CFFFEFA),
              borderRadius: const BorderRadius.all(Radius.circular(999)),
              border: Border.all(
                color: chosen ? color : const Color(0x17292B26),
                width: chosen ? 1.5 : 1,
              ),
              boxShadow: [
                if (chosen)
                  BoxShadow(
                    color: color.withValues(alpha: 0.6),
                    offset: const Offset(0, 8),
                    blurRadius: 14,
                    spreadRadius: -10,
                  ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                AnimatedScale(
                  duration: const Duration(milliseconds: 300),
                  curve: const Cubic(0.34, 1.56, 0.64, 1),
                  scale: chosen ? 1.3 : 1,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Flexible(
                  child: Text.rich(
                    TextSpan(
                      text: name,
                      children: [
                        if (value != null)
                          TextSpan(
                            text: '  $value',
                            style: const TextStyle(
                              fontWeight: FontWeight.w400,
                              fontFeatures: [FontFeature.tabularFigures()],
                              color: AppColors.inkMuted,
                            ),
                          ),
                      ],
                    ),
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.25,
                      fontWeight: FontWeight.w500,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The small print under a legend that says what a tap and a finger do.
class LegendHint extends StatelessWidget {
  const LegendHint(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      fontSize: 11.5,
      height: 1.35,
      color: AppColors.inkMuted,
    ),
  );
}
