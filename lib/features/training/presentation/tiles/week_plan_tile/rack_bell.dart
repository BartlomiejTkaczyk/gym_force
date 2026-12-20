import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/training/presentation/tiles/week_plan_tile/kettlebell.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// How a kettlebell shows its training.
enum BellLook {
  /// Without a day yet.
  spare(BellColors.plan),
  plan(BellColors.plan),

  /// Today's, still ahead.
  todo(BellColors.todo),
  active(BellColors.active),
  done(BellColors.done),
  missed(BellColors.missed);

  const BellLook(this.colors);

  final BellColors colors;

  /// What the bell says about its training, for screen readers.
  String label(AppLocalizations l10n) => switch (this) {
    spare => l10n.trainingWeekBellSpare,
    plan => l10n.trainingWeekBellPlanned,
    todo => l10n.trainingWeekBellTodo,
    active => l10n.trainingWeekBellActive,
    done => l10n.trainingWeekBellDone,
    missed => l10n.trainingWeekBellMissed,
  };
}

/// A bell let go on its way to its place.
const bellSlideDuration = Duration(milliseconds: 260);
const bellSlideCurve = Cubic(0.2, 0.8, 0.3, 1);

const _settle = Duration(milliseconds: 200);

/// A kettlebell of the rack with its shadow on the floor.
///
/// It reports every press on it, so it can be carried: a press on it is
/// never taken for a scroll of the page. [inHand] it is bigger, hangs
/// [offsetY] from its place and swings by [tilt]; its shadow stays on the
/// floor, small and pale. The bell of a training going on goes up and down.
class RackBell extends HookWidget {
  const RackBell({
    super.key,
    required this.look,
    required this.label,
    this.number,
    this.small = false,
    this.picked = false,
    this.inHand = false,
    this.following = false,
    this.offsetY = 0,
    this.tilt = 0,
    this.landed = 0,
    this.refused = 0,
    this.onTap,
    this.onPointerDown,
    this.onPointerMove,
    this.onPointerUp,
    this.onPointerCancel,
  });

  final BellLook look;

  /// What the bell is, for screen readers.
  final String label;
  final int? number;

  /// Standing on the mat, where the bells are smaller.
  final bool small;

  /// With its status open.
  final bool picked;
  final bool inHand;

  /// Moving with the finger: [offsetY] is taken at once, not eased into.
  final bool following;

  /// How far under its place the bell is drawn; above it when negative.
  final double offsetY;

  /// The swing of a carried bell about its handle, in degrees clockwise.
  final double tilt;

  /// Counts how many times the bell was set down: when it grows, the bell
  /// squashes where it lands and springs back.
  final int landed;

  /// Counts how many times the bell was pulled at and stayed: when it
  /// grows, the bell shakes its head.
  final int refused;

  /// What a screen reader's tap does; null when it does nothing.
  final VoidCallback? onTap;
  final PointerDownEventListener? onPointerDown;
  final PointerMoveEventListener? onPointerMove;
  final PointerUpEventListener? onPointerUp;
  final PointerCancelEventListener? onPointerCancel;

  /// How high the bell of a training going on is at the top of its way.
  static const _heaveLift = 10.0;

  static const _shadowSize = Size(36, 8);

  @override
  Widget build(BuildContext context) {
    final heave = useAnimationController(
      duration: const Duration(milliseconds: 1900),
    );
    final land = useAnimationController(
      duration: const Duration(milliseconds: 480),
    );
    final shake = useAnimationController(
      duration: const Duration(milliseconds: 340),
    );
    final still = MediaQuery.disableAnimationsOf(context);
    final heaving = look == BellLook.active && !still;
    final settle = still ? Duration.zero : _settle;

    useEffect(() {
      if (heaving) {
        heave.repeat();
      } else {
        heave
          ..stop()
          ..value = 0;
      }
      return null;
    }, [heaving]);
    useEffect(() {
      if (landed > 0 && !still) land.forward(from: 0);
      return null;
    }, [landed]);
    useEffect(() {
      if (refused > 0 && !still) shake.forward(from: 0);
      return null;
    }, [refused]);

    return Semantics(
      button: onTap != null,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: RawGestureDetector(
        behavior: HitTestBehavior.opaque,
        gestures: {
          // Wins every press, so the page does not scroll under a bell
          // carried up or down.
          EagerGestureRecognizer:
              GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
                EagerGestureRecognizer.new,
                (_) {},
              ),
        },
        child: Listener(
          onPointerDown: onPointerDown,
          onPointerMove: onPointerMove,
          onPointerUp: onPointerUp,
          onPointerCancel: onPointerCancel,
          child: SizedBox.fromSize(
            size: Kettlebell.size,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: (Kettlebell.size.width - _shadowSize.width) / 2,
                  bottom: -2,
                  width: _shadowSize.width,
                  height: _shadowSize.height,
                  // The shadow is paler in hand, and smaller and paler
                  // while the bell is up. Its strength goes into the paint,
                  // so the blurred shape needs no opacity layer over it.
                  child: TweenAnimationBuilder(
                    tween: Tween<double>(end: inHand ? 0.4 : 1),
                    duration: settle,
                    builder: (context, strength, _) => AnimatedScale(
                      scale: inHand
                          ? 0.6
                          : small
                          ? 0.72
                          : picked
                          ? 0.85
                          : 1,
                      duration: settle,
                      child: AnimatedBuilder(
                        animation: heave,
                        builder: (context, _) {
                          final heaved = _heaveOf(heave.value);

                          return Transform.scale(
                            scale: 1 - 0.28 * heaved,
                            child: CustomPaint(
                              painter: _ShadowPainter(
                                strength * (1 - 0.45 * heaved),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                TweenAnimationBuilder(
                  tween: Tween<double>(end: offsetY),
                  duration: following || still
                      ? Duration.zero
                      : bellSlideDuration,
                  curve: bellSlideCurve,
                  builder: (context, offsetY, child) => Transform.translate(
                    offset: Offset(0, offsetY),
                    child: child,
                  ),
                  child: AnimatedRotation(
                    turns: tilt / 360,
                    // About its handle.
                    alignment: const Alignment(0, -0.76),
                    duration: settle,
                    curve: Curves.easeOut,
                    child: AnimatedScale(
                      scale: inHand
                          ? 1.1
                          : small
                          ? 0.72
                          : 1,
                      alignment: Alignment.bottomCenter,
                      duration: settle,
                      curve: Curves.easeOut,
                      child: AnimatedBuilder(
                        animation: Listenable.merge([heave, land, shake]),
                        builder: (context, child) {
                          final squash = _squashOf(land.value);

                          return Transform.translate(
                            offset: Offset(
                              0,
                              squash.rise - _heaveLift * _heaveOf(heave.value),
                            ),
                            child: Transform.rotate(
                              angle: _shakeOf(shake.value) * math.pi / 180,
                              alignment: Alignment.bottomCenter,
                              child: Transform.scale(
                                scaleX: squash.wide,
                                scaleY: squash.tall,
                                alignment: Alignment.bottomCenter,
                                child: child,
                              ),
                            ),
                          );
                        },
                        child: Kettlebell(
                          colors: look.colors,
                          number: number,
                          ticked: look == BellLook.done,
                          // Picked up by its handle, a knocked-over bell
                          // hangs upright.
                          toppled: look == BellLook.missed && !inHand,
                        ),
                      ),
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

/// How far up the bell of a training going on is, from 0 to 1, at [round]
/// of one round of its way: up for the first 45%, then back down.
double _heaveOf(double round) => round < 0.45
    ? Curves.easeInOut.transform(round / 0.45)
    : 1 - Curves.easeInOut.transform((round - 0.45) / 0.55);

/// The shape of a bell set down, at [time] of its landing from 0 to 1: it
/// is still on its way for the first half, then squashes where it lands,
/// springs up a little and settles. [wide] and [tall] are how much wider
/// and taller it is, [rise] how far it is moved (up when negative).
({double wide, double tall, double rise}) _squashOf(double time) {
  const squashed = (wide: 1.1, tall: 0.86, rise: 0.0);
  const sprung = (wide: 0.97, tall: 1.04, rise: -3.0);
  const settled = (wide: 1.0, tall: 1.0, rise: 0.0);

  ({double wide, double tall, double rise}) between(
    ({double wide, double tall, double rise}) from,
    ({double wide, double tall, double rise}) to,
    double start,
    double end,
  ) {
    final part = (time - start) / (end - start);
    return (
      wide: from.wide + (to.wide - from.wide) * part,
      tall: from.tall + (to.tall - from.tall) * part,
      rise: from.rise + (to.rise - from.rise) * part,
    );
  }

  if (time <= 0.5 || time >= 1) return settled;
  if (time < 0.68) return between(settled, squashed, 0.5, 0.68);
  if (time < 0.85) return between(squashed, sprung, 0.68, 0.85);
  return between(sprung, settled, 0.85, 1);
}

/// The turn of a bell shaking its head, in degrees, at [time] of the shake
/// from 0 to 1: left, right, a little left and back.
double _shakeOf(double time) {
  const turns = [0.0, -6.0, 5.0, -3.0, 0.0];
  if (time <= 0 || time >= 1) return 0;
  final eased = Curves.easeOut.transform(time) * (turns.length - 1);
  final from = eased.floor().clamp(0, turns.length - 2);
  return turns[from] + (turns[from + 1] - turns[from]) * (eased - from);
}

/// The soft shadow of a bell on the floor, at [strength] from 0, none, to
/// 1, the whole shadow.
class _ShadowPainter extends CustomPainter {
  const _ShadowPainter(this.strength);

  final double strength;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawOval(
    Offset.zero & size,
    Paint()
      ..color = AppColors.night900.withValues(alpha: 0.4 * strength)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
  );

  @override
  bool shouldRepaint(_ShadowPainter old) => old.strength != strength;
}
