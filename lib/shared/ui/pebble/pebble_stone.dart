import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/shared/ui/pebble/pebble_ice.dart';
import 'package:gym_force/shared/ui/pebble/pebble_look.dart';
import 'package:gym_force/shared/ui/pebble/pebble_motion.dart';
import 'package:gym_force/shared/ui/pebble/pebble_stone_painter.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';

/// How long a Pebble eases into a new status.
const _changeDuration = Duration(milliseconds: 700);

/// The stone of a Pebble: its colour and motion show a [status].
///
/// The stone is [size] wide. Its torn edge, its shadow and the ice reach a
/// little beyond that, so leave some room around it.
class PebbleStone extends HookWidget {
  const PebbleStone({
    super.key,
    required this.status,
    this.icon,
    this.size = 62,
    this.frozen = false,
  });

  final DayAreaStatus status;

  /// Drawn on the stone. Without one the stone is plain.
  final IconData? icon;

  final double size;

  /// Whether the day is over. The Pebble then stands still under ice: how the
  /// day ended is fixed.
  final bool frozen;

  @override
  Widget build(BuildContext context) {
    final look = PebbleLook.of(status);
    final frame = _usePebbleFrame(look, frozen: frozen);
    final shader = _usePebbleStoneShader();
    final seed = useMemoized(() => math.Random().nextDouble());
    final icon = this.icon;
    final overhang = size * pebbleIceOverhang;

    final stone = SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.expand,
        children: [
          if (shader != null)
            CustomPaint(
              painter: PebbleStonePainter(
                shader: shader,
                frame: frame,
                seed: seed,
                pixelRatio: MediaQuery.devicePixelRatioOf(context),
              ),
            ),
          if (icon != null)
            TweenAnimationBuilder(
              tween: ColorTween(end: look.ink),
              duration: _changeDuration,
              builder: (context, ink, _) =>
                  Icon(icon, size: size * 0.35, color: ink),
            ),
          if (frozen)
            Positioned(
              left: -overhang,
              top: -overhang,
              right: -overhang,
              bottom: -overhang,
              child: PebbleIce(
                // Done, or nothing to do: the day went well for this Area.
                glowing:
                    status == DayAreaStatus.done ||
                    status == DayAreaStatus.none,
                seed: seed,
              ),
            ),
        ],
      ),
    );
    return kIsWeb ? RepaintBoundary(child: stone) : stone;
  }
}

/// Compare time slots instead of rounding a frame interval to whole ticks.
/// At 60 Hz the gap alternates between two and three display frames.
@visibleForTesting
int webPebbleFrame(Duration elapsed) =>
    elapsed.inMicroseconds * 24 ~/ Duration.microsecondsPerSecond;

/// Runs the motion of a Pebble and returns what to draw at the moment.
ValueListenable<PebbleFrame> _usePebbleFrame(
  PebbleLook look, {
  required bool frozen,
}) {
  final still = MediaQuery.disableAnimationsOf(useContext());
  final motion = useMemoized(() => PebbleMotion(look));
  final frame = useValueNotifier(motion.step(0));
  // The ticker reads it on every tick, so it must not be captured.
  final isFrozen = useRef(frozen)..value = frozen;

  final tickers = useSingleTickerProvider();
  final ticker = useMemoized(() {
    var last = Duration.zero;
    late final Ticker ticker;
    ticker = tickers.createTicker((elapsed) {
      // The count starts again whenever the ticker does.
      if (elapsed < last) last = Duration.zero;
      // Only throttle ambient motion. Keep the entire elapsed time for
      // the next step so that skipping a paint never slows the waves.
      if (kIsWeb &&
          !motion.isChanging &&
          webPebbleFrame(elapsed) == webPebbleFrame(last)) {
        return;
      }
      final seconds =
          (elapsed - last).inMicroseconds / Duration.microsecondsPerSecond;
      last = elapsed;
      // A long gap, e.g. after the app was in the background, must not make
      // the stone jump.
      frame.value = motion.step(math.min(seconds, 0.1), frozen: isFrozen.value);
      if (isFrozen.value && !motion.isChanging) ticker.stop();
    });
    return ticker;
  }, [tickers]);
  useEffect(() => ticker.dispose, [ticker]);

  useEffect(() {
    motion.moveTo(
      look,
      seconds: still
          ? 0
          : _changeDuration.inMilliseconds / Duration.millisecondsPerSecond,
    );
    frame.value = motion.step(0, frozen: frozen);

    // A frozen Pebble only finishes a change of status.
    final moves = !still && (!frozen || motion.isChanging);
    if (moves && !ticker.isActive) ticker.start();
    if (!moves && ticker.isActive) ticker.stop();
    return null;
  }, [look, frozen, still]);

  return frame;
}

/// Returns the shader of this Pebble's stone, or null until it has loaded.
PebbleStoneShader? _usePebbleStoneShader() {
  final program = useFuture(PebbleStoneShader.program);
  if (program.hasError) {
    Error.throwWithStackTrace(program.error!, program.stackTrace!);
  }

  final loaded = program.data;
  final shader = useMemoized(
    () => loaded == null ? null : PebbleStoneShader(loaded),
    [loaded],
  );
  useEffect(() => shader?.dispose, [shader]);
  return shader;
}
