import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The white dot at the tip of an arc slider, ringed in [color]; bigger
/// while held. [reached] fills it with [color] and a check.
class SliderKnob extends StatelessWidget {
  const SliderKnob({
    super.key,
    required this.size,
    required this.border,
    required this.color,
    required this.dragging,
    this.reached = false,
  });

  final double size;
  final double border;
  final Color color;
  final bool dragging;
  final bool reached;

  @override
  Widget build(BuildContext context) => AnimatedScale(
    scale: dragging ? 1.25 : 1,
    duration: const Duration(milliseconds: 200),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: reached ? color : const Color(0xFFFFFFFF),
        border: Border.all(color: color, width: border),
        boxShadow: dragging
            ? [
                BoxShadow(color: color.withValues(alpha: 0.2), spreadRadius: 6),
                BoxShadow(
                  color: AppColors.ink.withValues(alpha: 0.25),
                  offset: const Offset(0, 4),
                  blurRadius: 10,
                ),
              ]
            : [
                BoxShadow(
                  color: AppColors.ink.withValues(alpha: 0.22),
                  offset: const Offset(0, 1),
                  blurRadius: 3,
                ),
              ],
      ),
      child: reached
          ? const Icon(Icons.check, size: 13, color: Color(0xFFFFFFFF))
          : null,
    ),
  );
}
