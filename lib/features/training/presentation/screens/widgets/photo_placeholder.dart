import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Stands in for a photo there is none of yet: grey stripes, a picture
/// icon and the [caption], if any. With a [label] it is read out as an
/// image; without one it is only decoration.
class PhotoPlaceholder extends StatelessWidget {
  const PhotoPlaceholder({
    super.key,
    this.label,
    this.caption,
    this.iconSize = 28,
  });

  final String? label;
  final String? caption;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final drawing = CustomPaint(
      painter: const _StripesPainter(),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Icon(
              Icons.image_outlined,
              size: iconSize,
              color: AppColors.inkSubtle,
            ),
            if (caption case final caption?)
              Text(
                caption,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.inkSubtle,
                ),
              ),
          ],
        ),
      ),
    );

    return switch (label) {
      final label? => Semantics(
        image: true,
        label: label,
        child: ExcludeSemantics(child: drawing),
      ),
      null => ExcludeSemantics(child: drawing),
    };
  }
}

/// Diagonal stripes, 8 pixels dark and 8 light, over a light grey.
class _StripesPainter extends CustomPainter {
  const _StripesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = AppColors.ink.withValues(alpha: 0.05),
    );
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    final stripe = Paint()
      ..color = AppColors.ink.withValues(alpha: 0.035)
      ..strokeWidth = 8;
    // Lines going up to the right, 16 pixels apart across them: further
    // apart along the edge.
    const gap = 16 * 1.4142;
    for (var x = -size.height; x < size.width + size.height; x += gap) {
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x + size.height, 0),
        stripe,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_StripesPainter old) => false;
}
