/// What the user's nights aim at: the sleep goal and the usual time it
/// takes to fall asleep.
class SleepTargets {
  const SleepTargets({required this.goalMinutes, required this.latencyMinutes});

  final int goalMinutes;
  final int latencyMinutes;

  Duration get goal => Duration(minutes: goalMinutes);
  Duration get latency => Duration(minutes: latencyMinutes);
}
