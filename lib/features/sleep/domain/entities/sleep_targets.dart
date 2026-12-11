/// What the user's nights aim at: the sleep goal and the usual time it
/// takes to fall asleep.
class SleepTargets {
  const SleepTargets({required this.goalMinutes, required this.latencyMinutes});

  /// The targets until the user changes the sleep settings: 8 h of sleep,
  /// 15 min to fall asleep.
  static const initial = SleepTargets(goalMinutes: 480, latencyMinutes: 15);

  final int goalMinutes;
  final int latencyMinutes;

  Duration get goal => Duration(minutes: goalMinutes);
  Duration get latency => Duration(minutes: latencyMinutes);
}
