import 'dart:math' as math;

import 'package:gym_force/features/training/domain/enums/week_training_status.dart';
import 'package:gym_force/features/training/presentation/tiles/week_plan_tile/kettlebell.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// What a training can be set to, in the order of the buttons.
const _choices = [
  WeekTrainingStatus.planned,
  WeekTrainingStatus.done,
  WeekTrainingStatus.missed,
];

/// The status of a training to choose from: "W planie", "Zrobiony" or
/// "Opuszczony", the one it is set to filled with its colour. A tip under
/// the box points down at the training's kettlebell.
class StatusChoice extends StatelessWidget {
  const StatusChoice({
    super.key,
    required this.status,
    required this.dayLabel,
    required this.tipX,
    required this.onChosen,
  });

  /// As tall as the mat it lies over.
  static const height = 56.0;

  /// What the training is set to; none is filled while it is going on.
  final WeekTrainingStatus status;

  /// The day of the training, for screen readers, e.g. "piątek 27".
  final String dayLabel;

  /// The middle of the kettlebell, from the left edge.
  final double tipX;

  final ValueChanged<WeekTrainingStatus> onChosen;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: Tween<double>(begin: 0, end: 1),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 250),
    curve: const Cubic(0.32, 0.72, 0, 1),
    builder: (context, shown, child) => Opacity(
      opacity: shown,
      child: Transform.scale(scale: 0.94 + 0.06 * shown, child: child),
    ),
    child: Semantics(
      container: true,
      label: context.l10n.trainingWeekStatusPicker(dayLabel),
      child: SizedBox(
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: tipX - 6,
              bottom: -5,
              child: Transform.rotate(
                angle: math.pi / 4,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.all(Radius.circular(3)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x1F292B26),
                        offset: Offset(2, 2),
                        blurRadius: 2,
                        spreadRadius: -1,
                      ),
                    ],
                  ),
                  child: SizedBox.square(dimension: 12),
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.all(Radius.circular(18)),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x73343828),
                      offset: Offset(0, 10),
                      blurRadius: 24,
                      spreadRadius: -10,
                    ),
                    BoxShadow(color: Color(0x0F292B26), spreadRadius: 1),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    spacing: 6,
                    children: [
                      for (final choice in _choices)
                        Expanded(
                          // Wider for a longer name, as the names differ.
                          flex: _labelOf(choice, context.l10n).length + 4,
                          child: _ChoiceButton(
                            status: choice,
                            chosen: choice == status,
                            onTap: () => onChosen(choice),
                          ),
                        ),
                    ],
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

String _labelOf(WeekTrainingStatus status, AppLocalizations l10n) =>
    switch (status) {
      WeekTrainingStatus.done => l10n.trainingWeekStatusDone,
      WeekTrainingStatus.missed => l10n.trainingWeekStatusMissed,
      _ => l10n.trainingWeekStatusPlanned,
    };

Color _colorOf(WeekTrainingStatus status) => switch (status) {
  WeekTrainingStatus.done => BellColors.done.deep,
  WeekTrainingStatus.missed => BellColors.missed.base,
  _ => BellColors.plan.base,
};

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.status,
    required this.chosen,
    required this.onTap,
  });

  final WeekTrainingStatus status;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = _colorOf(status);
    final iconColor = chosen ? const Color(0xFFFFFFFF) : color;

    return Semantics(
      button: true,
      inMutuallyExclusiveGroup: true,
      checked: chosen,
      child: Material(
        color: chosen ? color : const Color(0x0D292B26),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                switch (status) {
                  WeekTrainingStatus.done => Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: iconColor,
                  ),
                  WeekTrainingStatus.missed => Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: iconColor,
                  ),
                  _ => CustomPaint(
                    size: const Size.square(14),
                    painter: _DashedCirclePainter(iconColor),
                  ),
                },
                Flexible(
                  child: Text(
                    _labelOf(status, context.l10n),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1,
                      fontWeight: FontWeight.w600,
                      color: chosen ? const Color(0xFFFFFFFF) : AppColors.ink,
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

/// A circle of eight dashes: a training that is only planned.
class _DashedCirclePainter extends CustomPainter {
  const _DashedCirclePainter(this.color);

  final Color color;

  static const _dashes = 8;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..color = color;
    final circle = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: size.width / 2 - 1.5,
    );
    const step = 2 * math.pi / _dashes;
    for (var dash = 0; dash < _dashes; dash++) {
      canvas.drawArc(circle, dash * step, step * 0.45, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter old) => old.color != color;
}
