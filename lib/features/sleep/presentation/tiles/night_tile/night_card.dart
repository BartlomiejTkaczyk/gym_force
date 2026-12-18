import 'package:flutter/widgets.dart';
import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/features/sleep/domain/enums/sleep_rating.dart';
import 'package:gym_force/features/sleep/presentation/formatters/sleep_formats.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_horizon.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_rating.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_sky.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_span.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_view.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_parts.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:intl/intl.dart';

/// The night card: one card for going to sleep, getting up and typing the
/// night in by hand. Only its sky changes with the hour.
///
/// At the top the night it is about. Under it how long the night is, and a
/// bar from falling asleep to waking up, each a dot with its time; a tap on
/// a time opens the dialog to type the night in. Once the night has ended,
/// "Jak się spało?". At the bottom the switch, "Idę spać" and "Wstaję",
/// with the sun and the moon over it.
class NightCard extends StatelessWidget {
  const NightCard({
    super.key,
    required this.view,
    required this.targets,
    required this.now,
    required this.onSleep,
    required this.onWake,
    required this.onSooner,
    required this.onLater,
    required this.onEdit,
    required this.onRate,
  });

  final NightView view;
  final SleepTargets targets;

  /// The time the card shows.
  final DateTime now;

  /// "Idę spać": the night starts, or is taken back when it goes on.
  final VoidCallback onSleep;

  /// "Wstaję": the night ends, or goes on again when it has ended.
  final VoidCallback onWake;

  /// "−10" and "+10".
  final VoidCallback onSooner;
  final VoidCallback onLater;

  /// Called with the time the user tapped.
  final ValueChanged<NightField> onEdit;

  /// Called with how the night felt, or null when the answer is taken back.
  final ValueChanged<SleepRating?> onRate;

  static const _radius = BorderRadius.all(Radius.circular(28));

  @override
  Widget build(BuildContext context) {
    final light = SkyLight.at(now);
    return TweenAnimationBuilder(
      tween: SkyInkTween(end: SkyInk.of(light)),
      duration: const Duration(milliseconds: 500),
      builder: (context, ink, _) => DecoratedBox(
        decoration: BoxDecoration(borderRadius: _radius, boxShadow: ink.cardShadows),
        child: ClipRRect(
          borderRadius: _radius,
          child: Stack(
            children: [
              Positioned.fill(child: NightSky(light: light)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: AnimatedSize(
                  duration: const Duration(milliseconds: 450),
                  curve: skyEase,
                  alignment: Alignment.topCenter,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Header(day: view.day, goalMinutes: targets.goalMinutes, ink: ink),
                      const SizedBox(height: 16),
                      NightSpan(
                        view: view,
                        goalMinutes: targets.goalMinutes,
                        ink: ink,
                        onSooner: onSooner,
                        onLater: onLater,
                        onEdit: onEdit,
                      ),
                      _Read(
                        caption: _caption(),
                        rating: view.phase == NightPhase.ended
                            ? NightRating(value: view.night!.rating, ink: ink, onChanged: onRate)
                            : null,
                        ink: ink,
                      ),
                      NightHorizon(
                        light: light,
                        ink: ink,
                        knob: switch (view.phase) {
                          NightPhase.falling || NightPhase.sleeping => NightKnob.sleep,
                          NightPhase.ended => NightKnob.wake,
                          NightPhase.empty => null,
                        },
                        withWake: !view.empty,
                        sleepEnabled: view.phase != NightPhase.ended,
                        onSleep: onSleep,
                        onWake: onWake,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// What the figure means, or what to do; null once the night has ended.
  String? _caption() {
    final goal = targets.goalMinutes;
    return switch (view.phase) {
      NightPhase.falling => 'Czas snu zacznie się liczyć o ${formatClock(view.asleepAt!)}.',
      NightPhase.sleeping =>
        view.minutes >= goal ? 'Cel ${formatDuration(goal)} osiągnięty.' : 'Tyle już śpisz.',
      NightPhase.ended => null,
      // In the evening, and in the small hours, the night is still to come.
      NightPhase.empty when view.day.day != now.day || now.hour < 4 =>
        'Idąc spać teraz, wyśpisz się do '
            '${formatClock(now.add(targets.latency + targets.goal))}.',
      NightPhase.empty => 'Ta noc nie ma jeszcze wpisu. Dotknij godziny, żeby ją wpisać.',
    };
  }
}

/// The night the card is about, and the goal.
class _Header extends StatelessWidget {
  const _Header({required this.day, required this.goalMinutes, required this.ink});

  final DateTime day;
  final int goalMinutes;
  final SkyInk ink;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  'Noc ${nightName(day, WeekdayNames.of(context))}',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.3,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                    color: ink.ink,
                    shadows: ink.textHalo,
                  ),
                ),
              ),
              Text(
                'pobudka ${DateFormat('d MMMM', locale).format(day)}',
                style: TextStyle(fontSize: 11, height: 1.3, color: ink.soft, shadows: ink.textHalo),
              ),
            ],
          ),
        ),
        Text(
          'cel: ${formatDuration(goalMinutes)} snu',
          style: TextStyle(fontSize: 12, color: ink.soft, shadows: ink.textHalo),
        ),
      ],
    );
  }
}

/// Under the night: what the figure means or what to do, and once the
/// night has ended how it felt. Room is kept for the answer, so the switch
/// does not jump.
class _Read extends StatelessWidget {
  const _Read({required this.caption, required this.rating, required this.ink});

  final String? caption;
  final Widget? rating;
  final SkyInk ink;

  @override
  Widget build(BuildContext context) {
    final caption = this.caption;
    final rating = this.rating;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        children: [
          if (caption != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                caption,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                  color: ink.soft,
                  shadows: ink.textHalo,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 34),
              child: rating == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(padding: const EdgeInsets.only(top: 6), child: rating),
            ),
          ),
        ],
      ),
    );
  }
}
