import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';

/// A soft pastel backdrop with blurred blobs of colour. It gives the glass
/// surfaces something to blur.
class HomeBackground extends StatelessWidget {
  const HomeBackground({super.key});

  @override
  Widget build(BuildContext context) => const ColoredBox(
    color: AppColors.mist,
    child: Stack(
      children: [
        Positioned(
          top: -226,
          left: -226,
          child: _Blob(color: Color(0xFFD9D5FF), opacity: 0.8),
        ),
        Positioned(
          top: 94,
          right: -242,
          child: _Blob(color: Color(0xFFCFE2FF), opacity: 0.8),
        ),
        Positioned(
          bottom: -226,
          left: -170,
          child: _Blob(color: Color(0xFFF1DCF6), opacity: 0.7),
        ),
      ],
    ),
  );
}

/// A circle of colour 320 pixels wide, blurred far beyond its edge.
class _Blob extends StatelessWidget {
  const _Blob({required this.color, required this.opacity});

  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 580,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: opacity),
            color.withValues(alpha: opacity * 0.9),
            color.withValues(alpha: opacity * 0.5),
            color.withValues(alpha: opacity * 0.1),
            color.withValues(alpha: 0),
          ],
          stops: const [0, 0.3, 0.55, 0.8, 1],
        ),
      ),
    ),
  );
}
