import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A soft golden glow, [size] across, to put behind what was done beyond
/// the plan, such as an extra training: strongest in its middle, fading
/// out to its edge.
class ExtraGlow extends StatelessWidget {
  const ExtraGlow({super.key, required this.size});

  final double size;

  /// How strong the gold is in the middle, from 0 to 1.
  static const _strength = 0.75;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            AppColors.gold.withValues(alpha: _strength),
            AppColors.gold.withValues(alpha: _strength * 0.7),
            AppColors.gold.withValues(alpha: 0),
          ],
          stops: const [0, 0.55, 1],
        ),
      ),
    ),
  );
}
