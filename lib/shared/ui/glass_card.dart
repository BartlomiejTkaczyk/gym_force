import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';

/// A card: a warm white surface with a thin edge and a soft, wide shadow.
/// What is in it is cut to its rounded corners.
class GlassCard extends StatelessWidget {
  const GlassCard({super.key, this.padding = EdgeInsets.zero, this.child});

  static const _radius = BorderRadius.all(Radius.circular(28));

  final EdgeInsetsGeometry padding;
  final Widget? child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      borderRadius: _radius,
      boxShadow: [
        BoxShadow(
          color: Color(0x1A343828),
          offset: Offset(0, 12),
          blurRadius: 32,
          spreadRadius: -14,
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: _radius,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: _radius,
          border: Border.all(color: AppColors.rule),
        ),
        child: Padding(padding: padding, child: child),
      ),
    ),
  );
}
