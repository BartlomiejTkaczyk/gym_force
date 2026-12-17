import 'package:gym_force/core/result/result.dart';

/// The countdown of a rest that the system shows outside the app: on the
/// Lock Screen and in the Dynamic Island. There is one at a time: a new one
/// takes the place of the last.
abstract interface class RestCountdown {
  /// Counts down from [startedAt] to [endsAt], with [next] said under it,
  /// or moves the countdown already shown to them. The system lets it
  /// start only with the app on the screen.
  Future<Result<void>> show({
    required DateTime startedAt,
    required DateTime endsAt,
    required String next,
  });

  /// Takes the countdown away.
  Future<Result<void>> end();
}
