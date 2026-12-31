import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_sky.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_view.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_icons.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_parts.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';
import 'package:gym_force/shared/ui/formatters/time_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/ambient_clock.dart';
import 'package:gym_force/shared/ui/formatters/emphasized_spans.dart';

/// The night from falling asleep to waking up: how long it is, large, and
/// under it a bar from one dot to the other that fills as the night goes on.
///
/// Before the user falls asleep the figure is a countdown, with "−10" and
/// "+10" beside it to move falling asleep. Each dot has its time under it,
/// and a tap on it opens the dialog to type the night in. With only the
/// time of falling asleep, the right dot is the waking up the goal asks for.
class NightSpan extends StatelessWidget {
  const NightSpan({
    super.key,
    required this.view,
    required this.goalMinutes,
    required this.ink,
    required this.onSooner,
    required this.onLater,
    required this.onEdit,
  });

  final NightView view;
  final int goalMinutes;
  final SkyInk ink;
  final VoidCallback onSooner;
  final VoidCallback onLater;

  /// Called with the time the user tapped.
  final ValueChanged<NightField> onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final asleepAt = view.asleepAt;
    final planned = view.wokeAt == null && asleepAt != null;
    final wokeAt = view.wokeAt ?? asleepAt?.add(Duration(minutes: goalMinutes));
    final fill = switch (view.phase) {
      NightPhase.sleeping => (view.minutes / goalMinutes).clamp(0.0, 1.0),
      NightPhase.ended => 1.0,
      NightPhase.empty || NightPhase.falling => 0.0,
    };

    return Column(
      children: [
        SizedBox(
          height: 40,
          child: Center(
            child: view.phase == NightPhase.falling
                ? FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _Countdown(
                      left: view.left,
                      canFallLater: view.canFallLater,
                      ink: ink,
                      onSooner: onSooner,
                      onLater: onLater,
                    ),
                  )
                : DurationFigure(
                    minutes: view.empty ? null : view.minutes,
                    ink: ink.ink,
                    soft: ink.soft,
                    halo: ink.textHalo,
                    lifted: ink.dayness > 0.5,
                  ),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 54,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // From the middle of one dot to the middle of the other.
              Positioned(
                left: 32 - 5,
                right: 32 - 5,
                top: 2,
                height: 10,
                child: TweenAnimationBuilder(
                  tween: Tween(end: fill),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.ease,
                  builder: (context, fill, _) => CustomPaint(
                    painter: _TrackPainter(
                      fill: fill,
                      live: view.phase == NightPhase.sleeping,
                      ink: ink,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                width: 64,
                child: _End(
                  spoken: l10n.sleepNightTileAsleepTime,
                  label: l10n.sleepNightTileAsleepLabel,
                  time: asleepAt,
                  look: view.phase == NightPhase.falling
                      ? _DotLook.pending
                      : asleepAt == null
                      ? _DotLook.blank
                      : _DotLook.set,
                  color: ink.dotAsleep,
                  glow: const Color(0x99D6DEFF),
                  ink: ink,
                  onTap: () => onEdit(NightField.asleep),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                width: 64,
                child: _End(
                  spoken: planned
                      ? l10n.sleepNightTilePlannedWokeTime
                      : l10n.sleepNightTileWokeTime,
                  label: planned
                      ? l10n.sleepNightTilePlannedLabel
                      : l10n.sleepNightTileWokeLabel,
                  time: wokeAt,
                  look: planned
                      ? _DotLook.planned
                      : wokeAt == null
                      ? _DotLook.blank
                      : _DotLook.set,
                  color: ink.dotWoke,
                  glow: const Color(0xB3FFC864),
                  ink: ink,
                  onTap: view.wakeOpen ? () => onEdit(NightField.woke) : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Before falling asleep: the time left in a glass chip, so it is not taken
/// for the time slept, with "−10" and "+10" beside it.
class _Countdown extends StatelessWidget {
  const _Countdown({
    required this.left,
    required this.canFallLater,
    required this.ink,
    required this.onSooner,
    required this.onLater,
  });

  final Duration left;
  final bool canFallLater;
  final SkyInk ink;
  final VoidCallback onSooner;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final time = formatTimer(
      (left.inMilliseconds / 1000).ceil(),
      l10n.localeName,
      showHours: true,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        _StepButton(
          text: '−10',
          label: l10n.sleepNightTileSoonerButton,
          ink: ink,
          onTap: onSooner,
        ),
        Semantics(
          label: l10n.sleepNightTileCountdownSpoken(
            (left.inSeconds / 60).ceil(),
          ),
          excludeSemantics: true,
          child: Container(
            height: 38,
            padding: const EdgeInsets.fromLTRB(13, 0, 16, 0),
            decoration: BoxDecoration(
              color: ink.glass,
              borderRadius: const BorderRadius.all(Radius.circular(19)),
              border: Border.all(color: ink.line),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                MoonIcon(color: ink.dotAsleep, size: 16),
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: ink.ink,
                    ),
                    children: emphasizedSpans(
                      l10n.sleepNightTileCountdown(time),
                      time,
                      const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        _StepButton(
          text: '+10',
          label: l10n.sleepNightTileLaterButton,
          ink: ink,
          onTap: canFallLater ? onLater : null,
        ),
      ],
    );
  }
}

/// "−10" or "+10": a small glass pill. Without [onTap] it is faded.
class _StepButton extends HookWidget {
  const _StepButton({
    required this.text,
    required this.label,
    required this.ink,
    required this.onTap,
  });

  final String text;
  final String label;
  final SkyInk ink;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final pressed = useState(false);
    final enabled = onTap != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
        child: GestureDetector(
          onTapDown: enabled ? (_) => pressed.value = true : null,
          onTapCancel: () => pressed.value = false,
          onTapUp: (_) => pressed.value = false,
          onTap: onTap,
          child: AnimatedScale(
            scale: pressed.value ? 0.94 : 1,
            duration: const Duration(milliseconds: 120),
            child: AnimatedOpacity(
              opacity: enabled ? 1 : 0.38,
              duration: const Duration(milliseconds: 200),
              child: Container(
                width: 42,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ink.glass,
                  borderRadius: const BorderRadius.all(Radius.circular(19)),
                  border: Border.all(color: ink.line),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: ink.ink,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The dashed way from one dot to the other, the part of it the night has
/// gone filled in the dots' colours, and while the user sleeps a mark at
/// now. Drawn in a box 5 px wider than the way on each side.
class _TrackPainter extends CustomPainter {
  const _TrackPainter({
    required this.fill,
    required this.live,
    required this.ink,
  });

  /// How far the night has gone, 0…1.
  final double fill;
  final bool live;
  final SkyInk ink;

  @override
  void paint(Canvas canvas, Size size) {
    const start = 5.0;
    final length = size.width - 2 * start;
    final y = size.height / 2;

    final dash = Paint()
      ..color = ink.soft
      ..strokeWidth = 2;
    for (var x = start; x < start + length; x += 10) {
      canvas.drawLine(
        Offset(x, y),
        Offset((x + 6).clamp(start, start + length), y),
        dash,
      );
    }

    if (fill > 0) {
      final way = Rect.fromLTWH(start, y - 1, length, 2);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(start, y - 1, length * fill, 2),
          const Radius.circular(1),
        ),
        Paint()
          ..shader = LinearGradient(colors: [ink.dotAsleep, ink.dotWoke])
              .createShader(way),
      );
    }

    if (live) {
      final at = Offset(start + length * fill, y);
      canvas
        ..drawCircle(at, 9, Paint()..color = ink.glass)
        ..drawCircle(at, 5, Paint()..color = ink.ink);
    }
  }

  @override
  bool shouldRepaint(_TrackPainter old) =>
      old.fill != fill || old.live != live || old.ink != ink;
}

/// How a dot looks.
enum _DotLook {
  /// Its time is known.
  set,

  /// Its time is what the goal asks for.
  planned,

  /// The user is about to fall asleep: it breathes.
  pending,

  /// No time yet.
  blank,
}

/// One end of the night: its dot, its time and what it is. A tap opens the
/// dialog; without [onTap] the time cannot be typed in yet.
class _End extends StatelessWidget {
  const _End({
    required this.spoken,
    required this.label,
    required this.time,
    required this.look,
    required this.color,
    required this.glow,
    required this.ink,
    required this.onTap,
  });

  /// The time named for screen readers; it is given the time, or the words
  /// for no time.
  final String Function(String time) spoken;
  final String label;
  final DateTime? time;
  final _DotLook look;
  final Color color;
  final Color glow;
  final SkyInk ink;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final time = this.time;
    final shown = time == null ? '--:--' : formatLocalClock(context, time);
    final quiet = time == null || look == _DotLook.planned;
    return Semantics(
      button: true,
      enabled: onTap != null,
      label:
          '${spoken(time == null ? l10n.sleepNoTime : shown)} '
          '${onTap == null ? l10n.sleepNightTileFallAsleepFirst : l10n.sleepTypeInHint}',
      excludeSemantics: true,
      child: MouseRegion(
        cursor: onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Column(
            children: [
              SizedBox(
                height: 14,
                child: Center(
                  child: _Dot(
                    look: look,
                    color: color,
                    glow: glow,
                    soft: ink.soft,
                  ),
                ),
              ),
              SizedBox(
                height: 24,
                child: Center(
                  child: Text(
                    shown,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: quiet ? FontWeight.w500 : FontWeight.w600,
                      fontFeatures: const [FontFeature.tabularFigures()],
                      color: quiet ? ink.soft : ink.ink,
                      shadows: ink.textHalo,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 16,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    height: 16 / 11,
                    color: ink.soft,
                    shadows: ink.textHalo,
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

/// A dot of the night: filled with a glow once its time is known, a ring
/// in its colour when planned or about to come, which then breathes, and a
/// pale ring when there is no time.
class _Dot extends HookWidget {
  const _Dot({
    required this.look,
    required this.color,
    required this.glow,
    required this.soft,
  });

  final _DotLook look;
  final Color color;
  final Color glow;
  final Color soft;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final pending = look == _DotLook.pending && !still;
    // A second out and a second back.
    final breath = useAmbientLoop(
      period: const Duration(seconds: 2),
      running: pending,
    );

    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        if (pending)
          AnimatedBuilder(
            animation: breath,
            builder: (context, _) {
              final out = Curves.easeInOut.transform(
                1 - (2 * breath.value - 1).abs(),
              );
              return Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD6DEFF)
                          .withValues(alpha: 0.55 * (1 - out)),
                      spreadRadius: 6 * out,
                    ),
                  ],
                ),
              );
            },
          ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: look == _DotLook.set ? color : const Color(0x00000000),
            border: Border.all(
              color: look == _DotLook.blank ? soft : color,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: look == _DotLook.set ? glow : glow.withValues(alpha: 0),
                blurRadius: 10,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
