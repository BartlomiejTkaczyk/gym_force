import 'package:gym_force/features/training/domain/ports/rest_countdown.dart';
import 'package:gym_force/features/training/infrastructure/adapters/live_activity_rest_countdown.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'rest_countdown_provider.g.dart';

/// Counts a rest down outside the app: on the Lock Screen and in the
/// Dynamic Island.
@Riverpod(keepAlive: true)
RestCountdown restCountdown(Ref ref) {
  final countdown = LiveActivityRestCountdown();
  ref.onDispose(countdown.dispose);
  return countdown;
}
