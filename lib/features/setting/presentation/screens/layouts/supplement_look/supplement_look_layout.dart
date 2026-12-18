import 'package:gym_force/features/setting/domain/entities/supplement.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/supplements/supplement_color.dart';
import 'package:gym_force/shared/supplements/supplement_shape.dart';
import 'package:gym_force/shared/supplements/supplement_art.dart';
import 'package:gym_force/shared/supplements/supplement_palette.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of the choice of how a supplement looks: the supplement
/// big on top, then its seven shapes, each in the chosen colour, and the
/// colours.
class SupplementLookLayout extends StatelessWidget {
  const SupplementLookLayout({
    super.key,
    required this.supplement,
    required this.onShapeChanged,
    required this.onColorChanged,
    required this.onDone,
  });

  final Supplement supplement;
  final ValueChanged<SupplementShape> onShapeChanged;
  final ValueChanged<SupplementColor> onColorChanged;
  final VoidCallback onDone;

  static const _legendStyle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.inkMuted,
  );

  @override
  Widget build(BuildContext context) {
    final name = supplement.name.isEmpty
        ? context.l10n.settingSupplementNew
        : supplement.name;
    const shapes = SupplementShape.values;

    return Container(
      constraints: const BoxConstraints(maxWidth: 330),
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFEFA),
        borderRadius: const BorderRadius.all(Radius.circular(28)),
        border: Border.all(color: const Color(0xFFDEDFD6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40000000),
            offset: Offset(0, 25),
            blurRadius: 50,
            spreadRadius: -12,
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                context.l10n.settingSupplementLookTitle(name),
                style: const TextStyle(
                  fontSize: 17,
                  height: 1.25,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                  color: AppColors.ink,
                ),
              ),
            ),
            const SizedBox(height: 12),
            _Preview(supplement: supplement),
            const SizedBox(height: 16),
            Text(context.l10n.settingSupplementShape, style: _legendStyle),
            const SizedBox(height: 8),
            Column(
              spacing: 8,
              children: [
                for (var start = 0; start < shapes.length; start += 4)
                  Row(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = start; i < start + 4; i++)
                        Expanded(
                          child: i < shapes.length
                              ? _ShapeOption(
                                  shape: shapes[i],
                                  color: supplement.color,
                                  chosen: shapes[i] == supplement.shape,
                                  onTap: () => onShapeChanged(shapes[i]),
                                )
                              : const SizedBox.shrink(),
                        ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(context.l10n.settingSupplementColor, style: _legendStyle),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final color in SupplementColor.values)
                  _ColorOption(
                    color: color,
                    chosen: color == supplement.color,
                    onTap: () => onColorChanged(color),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Semantics(
              button: true,
              child: GestureDetector(
                onTap: onDone,
                child: Container(
                  height: 44,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.night900,
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  child: Text(
                    context.l10n.commonDone,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The supplement as it will look, on a glow of its colour. A new shape pops
/// in.
class _Preview extends StatelessWidget {
  const _Preview({required this.supplement});

  final Supplement supplement;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      height: 96,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        gradient: RadialGradient(
          center: const Alignment(0, -0.6),
          // 90% of the height, the shorter side.
          radius: 0.9,
          colors: [supplement.color.tones.light, const Color(0xFFFFFFFF)],
          stops: const [0, 0.75],
          transform: const _WidenToEllipse(),
        ),
      ),
      child: TweenAnimationBuilder<double>(
        key: ValueKey(supplement.shape),
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 450),
        curve: const Cubic(0.34, 1.56, 0.64, 1),
        builder: (context, progress, child) => Opacity(
          opacity: progress.clamp(0, 1),
          child: Transform.scale(scale: 0.6 + 0.4 * progress, child: child),
        ),
        child: SupplementArt(
          shape: supplement.shape,
          color: supplement.color,
          width: 80,
          tilt: supplement.shape.tilt,
        ),
      ),
    ),
  );
}

/// Stretches a round glow sideways, so it reaches 110% of the box's width
/// while keeping its height.
class _WidenToEllipse extends GradientTransform {
  const _WidenToEllipse();

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final scale = 1.1 * bounds.width / (0.9 * bounds.height);
    return Matrix4.diagonal3Values(scale, 1, 1)
      ..setTranslationRaw(bounds.center.dx * (1 - scale), 0, 0);
  }
}

class _ShapeOption extends StatelessWidget {
  const _ShapeOption({
    required this.shape,
    required this.color,
    required this.chosen,
    required this.onTap,
  });

  final SupplementShape shape;
  final SupplementColor color;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // The thicker edge of the chosen shape takes from the padding, so the
    // drawing stays in place.
    final edge = chosen ? 2.0 : 1.0;

    return Semantics(
      button: true,
      selected: chosen,
      label: shape.label(context.l10n),
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.fromLTRB(5 - edge, 11 - edge, 5 - edge, 7 - edge),
          decoration: BoxDecoration(
            color: chosen ? const Color(0xFFFFFFFF) : const Color(0x08292B26),
            borderRadius: const BorderRadius.all(Radius.circular(16)),
            border: Border.all(
              color: chosen ? color.tones.base : const Color(0x1A292B26),
              width: edge,
            ),
            boxShadow: chosen
                ? const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 4),
                      blurRadius: 6,
                      spreadRadius: -1,
                    ),
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 2),
                      blurRadius: 4,
                      spreadRadius: -2,
                    ),
                  ]
                : null,
          ),
          child: Column(
            spacing: 4,
            children: [
              SizedBox(
                height: 32,
                child: Center(
                  child: SupplementArt(
                    shape: shape,
                    color: color,
                    width: 40,
                    tilt: shape.optionTilt,
                  ),
                ),
              ),
              // Room for two lines: the long names take both.
              SizedBox(
                height: 26,
                child: Center(
                  child: Text(
                    shape.label(context.l10n),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 10.5,
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ColorOption extends StatelessWidget {
  const _ColorOption({
    required this.color,
    required this.chosen,
    required this.onTap,
  });

  final SupplementColor color;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tones = color.tones;

    return Semantics(
      button: true,
      selected: chosen,
      label: color.label(context.l10n),
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: const Alignment(-0.34, -0.94),
              end: const Alignment(0.34, 0.94),
              colors: [tones.light, tones.base, tones.deep],
              stops: const [0, 0.45, 1],
            ),
            border: chosen ? null : Border.all(color: const Color(0x1A292B26)),
            // A white ring inside a ring of the colour.
            boxShadow: chosen
                ? [
                    BoxShadow(color: tones.base, spreadRadius: 4),
                    const BoxShadow(color: Color(0xFFFFFFFF), spreadRadius: 2),
                  ]
                : null,
          ),
          child: chosen
              ? const Icon(Icons.check, size: 16, color: Color(0xFFFFFFFF))
              : null,
        ),
      ),
    );
  }
}
