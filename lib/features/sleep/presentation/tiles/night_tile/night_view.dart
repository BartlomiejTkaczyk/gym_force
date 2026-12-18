import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/features/sleep/presentation/states/night_state.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';

/// Where the card's night is.
enum NightPhase {
  /// Nothing typed in for it yet.
  empty,

  /// "Going to sleep" pressed, the user has not fallen asleep yet.
  falling,

  /// Asleep, not up yet.
  sleeping,

  /// Woken up.
  ended,
}

/// What the night card shows at a moment: the night it is about, the one
/// that belongs to [day].
class NightView {
  const NightView._({
    required this.day,
    required this.phase,
    required this.night,
    required this.asleepAt,
    required this.wokeAt,
    required this.left,
    required this.minutes,
    required this.wakeOpen,
  });

  /// The card's night at [now]: the one going on, or else the one that
  /// belongs to the day a night ending now would ([Night.dayOf]).
  factory NightView.of(NightState nights, SleepTargets targets, DateTime now) {
    final day = Night.dayOf(now);
    final latency = targets.latency;
    final going = nights.current;
    final night = going ?? nights.endedOn(day);
    final wakeOpen = NightEntry(
      day: day,
      current: true,
      targets: targets,
      night: night,
    ).wakeOpenAt(now);

    if (night == null) {
      return NightView._(
        day: day,
        phase: NightPhase.empty,
        night: null,
        asleepAt: null,
        wokeAt: null,
        left: Duration.zero,
        minutes: 0,
        wakeOpen: wakeOpen,
      );
    }
    final wokeAt = night.wokeAt;
    if (wokeAt != null) {
      return NightView._(
        day: day,
        phase: NightPhase.ended,
        night: night,
        asleepAt: night.asleepAt(latency, end: wokeAt),
        wokeAt: wokeAt,
        left: Duration.zero,
        minutes: night.sleptMinutes(latency, end: wokeAt),
        wakeOpen: wakeOpen,
      );
    }
    final asleepAt = night.plannedAsleepAt(latency);
    final left = asleepAt.difference(now);
    final falling = left > Duration.zero;
    return NightView._(
      day: day,
      phase: falling ? NightPhase.falling : NightPhase.sleeping,
      night: night,
      asleepAt: asleepAt,
      wokeAt: null,
      left: falling ? left : Duration.zero,
      minutes: falling ? 0 : now.difference(asleepAt).inMinutes,
      wakeOpen: wakeOpen,
    );
  }

  /// One tap on "−10" or "+10".
  static const fallingStep = Duration(minutes: 10);

  /// Falling asleep is not expected to take longer than this.
  static const longestFalling = Duration(hours: 2);

  final DateTime day;
  final NightPhase phase;

  /// The night going on or the one that has ended; null while [empty].
  final Night? night;

  /// When the user falls or fell asleep; null while [empty].
  final DateTime? asleepAt;

  /// When the user woke up; only once [ended].
  final DateTime? wokeAt;

  /// The time left before falling asleep while [NightPhase.falling].
  final Duration left;

  /// The sleep so far, or the whole night once it has ended.
  final int minutes;

  /// Whether the time of waking up can be typed in by hand yet.
  final bool wakeOpen;

  bool get empty => phase == NightPhase.empty;

  /// Whether a night goes on: falling asleep or asleep.
  bool get going => phase == NightPhase.falling || phase == NightPhase.sleeping;

  /// Whether "+10" can move falling asleep later still.
  bool get canFallLater =>
      phase == NightPhase.falling && left + fallingStep <= longestFalling;

  /// When the user falls asleep after "−10" at [now]: [fallingStep] sooner,
  /// or now when less than that is left.
  DateTime soonerAsleepAt(DateTime now) =>
      left > fallingStep ? asleepAt!.subtract(fallingStep) : now;

  /// When the user falls asleep after "+10".
  DateTime laterAsleepAt() => asleepAt!.add(fallingStep);
}
