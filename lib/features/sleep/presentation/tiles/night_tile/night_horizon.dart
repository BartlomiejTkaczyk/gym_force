import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_sky.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_icons.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_parts.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';

/// Which of the switch's buttons the pebble stands on.
enum NightKnob { sleep, wake }

/// The bottom of the night card: the switch, and over its top edge, as over
/// the horizon, the sun and the moon. They rise over it, go along an arc as
/// the hours pass and set behind it; through its glass their light still
/// shows.
///
/// The switch has "Going to sleep" alone, and once there is a time of falling
/// asleep "Getting up" comes in beside it. The pebble stands on the one that
/// was tapped: [knob].
class NightHorizon extends StatelessWidget {
  const NightHorizon({
    super.key,
    required this.light,
    required this.ink,
    required this.knob,
    required this.withWake,
    required this.sleepEnabled,
    required this.onSleep,
    required this.onWake,
  });

  final SkyLight light;
  final SkyInk ink;

  /// Where the pebble stands; null hides it.
  final NightKnob? knob;

  /// Whether "Getting up" is there.
  final bool withWake;

  /// Whether "Going to sleep" can be tapped.
  final bool sleepEnabled;

  final VoidCallback onSleep;
  final VoidCallback onWake;

  /// The room over the switch where the sun and the moon go.
  static const _sky = 88.0;

  /// How high they rise over the switch, at their highest.
  static const _rise = 54.0;

  /// The card's padding on each side: the arc is laid out on the whole card.
  static const _cardPadding = 16.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final cardWidth = width + 2 * _cardPadding;

      // Where a body on its way at t stands, its middle from the top of the
      // sky over the switch, and how high it is (SkyLight.heightOf).
      (Offset, double) place(double t) {
        final up = SkyLight.heightOf(t);
        final x = cardWidth * (0.24 + 0.52 * t.clamp(0.0, 1.0)) - _cardPadding;
        return (Offset(x, _sky - up * _rise), up);
      }

      final bodies = [
        (place(light.sun), const SunOrb()),
        (place(light.moon), const MoonOrb()),
      ];

      return SizedBox(
        height: _sky + _NightSwitch.height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Over the horizon, cut at it.
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: _sky,
              child: IgnorePointer(
                child: ClipRect(
                  clipper: const _AboveHorizon(),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      for (final ((at, up), body) in bodies)
                        _Body(at: at, opacity: (1 + up * 3).clamp(0.0, 1.0), child: body),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: _sky,
              child: _NightSwitch(
                ink: ink,
                knob: knob,
                withWake: withWake,
                sleepEnabled: sleepEnabled,
                onSleep: onSleep,
                onWake: onWake,
                // Behind the glass, blurred.
                behind: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    for (final ((at, up), body) in bodies)
                      _Body(
                        at: at.translate(0, -_sky),
                        opacity: (1 + up * 1.6).clamp(0.0, 1.0),
                        child: body,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

/// Everything over the box's bottom edge, far to the sides and up.
class _AboveHorizon extends CustomClipper<Rect> {
  const _AboveHorizon();

  @override
  Rect getClip(Size size) => Rect.fromLTRB(-200, -400, size.width + 200, size.height);

  @override
  bool shouldReclip(_AboveHorizon old) => false;
}

/// The sun or the moon with its middle [at].
class _Body extends StatelessWidget {
  const _Body({required this.at, required this.opacity, required this.child});

  final Offset at;
  final double opacity;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedPositioned(
    duration: const Duration(milliseconds: 900),
    curve: Curves.easeInOut,
    left: at.dx - orbSize / 2,
    top: at.dy - orbSize / 2,
    width: orbSize,
    height: orbSize,
    child: AnimatedOpacity(
      duration: const Duration(milliseconds: 900),
      opacity: opacity,
      child: child,
    ),
  );
}

/// "Going to sleep" and "Getting up" on a glass track, with the pebble on the one
/// that was tapped. [behind] shows blurred through the glass.
class _NightSwitch extends StatelessWidget {
  const _NightSwitch({
    required this.ink,
    required this.knob,
    required this.withWake,
    required this.sleepEnabled,
    required this.onSleep,
    required this.onWake,
    required this.behind,
  });

  final SkyInk ink;
  final NightKnob? knob;
  final bool withWake;
  final bool sleepEnabled;
  final VoidCallback onSleep;
  final VoidCallback onWake;
  final Widget behind;

  /// The track, and the names under it.
  static const height = 60.0 + 6 + 16;

  static const _radius = BorderRadius.all(Radius.circular(30));

  static const _shadows = [
    BoxShadow(color: Color(0x806E4678), offset: Offset(0, 8), blurRadius: 20, spreadRadius: -12),
  ];

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final knob = this.knob;
        final knobAt = !withWake
            ? 0.5
            : knob == NightKnob.wake
            ? 0.75
            : 0.25;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 60,
              child: OuterShadow(
                shadows: _shadows,
                radius: 30,
                duration: const Duration(milliseconds: 500),
                child: ClipRRect(
                  borderRadius: _radius,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      IgnorePointer(
                        child: ImageFiltered(
                          imageFilter: ui.ImageFilter.blur(sigmaX: 9, sigmaY: 9),
                          child: behind,
                        ),
                      ),
                      ColoredBox(color: ink.glassLow),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: _radius,
                          border: Border.all(color: ink.lineLow),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0x33FFFFFF), Color(0x00FFFFFF)],
                            stops: [0, 0.44],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 650),
              curve: const Cubic(0.34, 1.56, 0.64, 1),
              left: width * knobAt - 24,
              top: 6,
              child: IgnorePointer(
                child: AnimatedScale(
                  scale: knob != null ? 1 : 0.4,
                  duration: const Duration(milliseconds: 500),
                  curve: const Cubic(0.34, 1.56, 0.64, 1),
                  child: AnimatedOpacity(
                    opacity: knob != null ? 1 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: const _Knob(),
                  ),
                ),
              ),
            ),
            // "Getting up" makes room for itself beside "Going to sleep".
            TweenAnimationBuilder(
              tween: Tween(end: withWake ? 1.0 : 0.0),
              duration: const Duration(milliseconds: 550),
              curve: skyEase,
              builder: (context, share, _) {
                final sleepWidth = width / (1 + share);
                return Row(
                  children: [
                    SizedBox(
                      width: sleepWidth,
                      child: _SwitchButton(
                        label: context.l10n.sleepNightTileBedButton,
                        icon: (color) => MoonIcon(color: color, strokeWidth: 1.9),
                        on: knob == NightKnob.sleep,
                        enabled: sleepEnabled,
                        ink: ink,
                        onTap: onSleep,
                      ),
                    ),
                    SizedBox(
                      width: width - sleepWidth,
                      child: ClipRect(
                        child: OverflowBox(
                          minWidth: width / 2,
                          maxWidth: width / 2,
                          child: AnimatedOpacity(
                            opacity: withWake ? 1 : 0,
                            duration: Duration(milliseconds: withWake ? 350 : 200),
                            curve: withWake ? const Interval(0.4, 1) : Curves.linear,
                            child: ExcludeSemantics(
                              excluding: !withWake,
                              child: IgnorePointer(
                                ignoring: !withWake,
                                child: _SwitchButton(
                                  label: context.l10n.sleepNightTileWakeButton,
                                  icon: (color) => SunIcon(color: color, strokeWidth: 1.9),
                                  on: knob == NightKnob.wake,
                                  enabled: true,
                                  ink: ink,
                                  onTap: onWake,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        );
      },
    ),
  );
}

/// The pebble: pearl white, lit from the top left.
class _Knob extends StatelessWidget {
  const _Knob();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 48,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: Alignment(-0.28, -0.4),
          radius: 0.95,
          colors: [Color(0xFFFFFFFF), Color(0xFFEDEEF1), Color(0xFFBFC3CB)],
          stops: [0, 0.55, 1],
        ),
        boxShadow: [
          BoxShadow(color: Color(0x2EFFFFFF), spreadRadius: 4),
          BoxShadow(color: Color(0x8C000000), offset: Offset(0, 6), blurRadius: 14, spreadRadius: -4),
        ],
      ),
    ),
  );
}

/// A button of the switch: its icon in the track and its name under it.
/// On the pebble the icon turns dark.
class _SwitchButton extends StatelessWidget {
  const _SwitchButton({
    required this.label,
    required this.icon,
    required this.on,
    required this.enabled,
    required this.ink,
    required this.onTap,
  });

  final String label;
  final Widget Function(Color color) icon;
  final bool on;
  final bool enabled;
  final SkyInk ink;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    toggled: on,
    enabled: enabled,
    label: label,
    excludeSemantics: true,
    child: MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? onTap : null,
        child: AnimatedOpacity(
          opacity: enabled ? 1 : 0.42,
          duration: const Duration(milliseconds: 300),
          child: Column(
            children: [
              SizedBox(
                height: 60,
                child: Center(
                  child: TweenAnimationBuilder(
                    tween: ColorTween(end: on ? AppColors.night900 : ink.lowSoft),
                    duration: const Duration(milliseconds: 400),
                    builder: (context, color, _) => icon(color ?? ink.lowSoft),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 400),
                style: TextStyle(
                  fontSize: 12.5,
                  height: 16 / 12.5,
                  fontWeight: FontWeight.w600,
                  color: on ? ink.low : ink.lowSoft,
                ),
                child: Text(label, maxLines: 1, softWrap: false),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
