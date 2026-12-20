import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/entities/rest_countdown_texts.dart';

/// The countdown of a rest that the system shows outside the app: on the
/// Lock Screen and in the Dynamic Island. There is one at a time: a new one
/// takes the place of the last.
abstract interface class RestCountdown {
  /// Counts down from [startedAt] to [endsAt] before the set [nextSet], of
  /// [setCount], of [exercise], with [texts], or moves the countdown
  /// already shown to them. The system lets it start only with the app on
  /// the screen.
  Future<Result<void>> show({
    required DateTime startedAt,
    required DateTime endsAt,
    required String exercise,
    required int nextSet,
    required int setCount,
    required RestCountdownTexts texts,
  });

  /// Takes the countdown away.
  Future<Result<void>> end();

  /// Emits when the user ends the rest with "Skip" on the countdown,
  /// while the app is awake to hear it; [takeSkip] then says when.
  Stream<void> get skips;

  /// When the user ended the rest with "Skip" on the countdown, if they
  /// did since this was last asked; the countdown is already taken away.
  Future<Result<DateTime?>> takeSkip();
}
