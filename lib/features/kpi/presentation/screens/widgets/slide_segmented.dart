import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A few options side by side, one chosen: the dark thumb slides to it.
class SlideSegmented<T> extends StatelessWidget {
  const SlideSegmented({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  /// Names the choice for screen readers, e.g. "Widok".
  final String label;

  /// Each option with its name.
  final List<(T, String)> options;
  final T value;
  final ValueChanged<T> onChanged;

  static const _style = TextStyle(fontSize: 13, fontWeight: FontWeight.w600);
  static const _padding = 12.0;
  static const _spring = Cubic(0.34, 1.36, 0.64, 1);

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final naturalWidths = [
      for (final (_, name) in options) _textWidth(name, scaler) + 2 * _padding,
    ];
    final naturalWidth = naturalWidths.fold(0.0, (a, b) => a + b);
    final chosen = options.indexWhere((option) => option.$1 == value);

    return LayoutBuilder(
      builder: (context, constraints) {
        final available = (constraints.maxWidth - 4).clamp(
          0.0,
          double.infinity,
        );
        final width = naturalWidth.clamp(0.0, available).toDouble();
        final widths = [
          for (final natural in naturalWidths) natural * width / naturalWidth,
        ];
        final left = widths
            .take(chosen < 0 ? 0 : chosen)
            .fold(0.0, (a, b) => a + b);

        return Semantics(
          label: label,
          container: true,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Color(0x0F292B26),
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            child: SizedBox(
              height: 32,
              width: width,
              child: Stack(
                children: [
                  if (chosen >= 0)
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 380),
                      curve: _spring,
                      left: left,
                      top: 0,
                      bottom: 0,
                      width: widths[chosen],
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.night900,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x24292B26),
                              offset: Offset(0, 1),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  Row(
                    children: [
                      for (final (index, (id, name)) in options.indexed)
                        Semantics(
                          button: true,
                          selected: index == chosen,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => onChanged(id),
                            child: SizedBox(
                              width: widths[index],
                              height: 32,
                              child: Center(
                                child: AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 200),
                                  style: _style.copyWith(
                                    color: index == chosen
                                        ? AppColors.surface
                                        : AppColors.inkMuted,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 3,
                                    ),
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        name,
                                        maxLines: 1,
                                        softWrap: false,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  double _textWidth(String name, TextScaler scaler) {
    final painter = TextPainter(
      text: TextSpan(text: name, style: _style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout();
    final width = painter.width.ceilToDouble();
    painter.dispose();
    return width;
  }
}
