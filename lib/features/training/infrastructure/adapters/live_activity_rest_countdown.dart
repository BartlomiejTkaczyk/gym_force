import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/ports/rest_countdown.dart';
import 'package:gym_force/shared/logging/app_log.dart';

/// Shows the countdown as a Live Activity on iOS, through
/// `ios/Runner/RestCountdownChannel.swift`; its look is in
/// `ios/RestActivity/`. Before iOS 16.2, with Live Activities turned off in
/// the settings, and on other platforms it does nothing.
final class LiveActivityRestCountdown implements RestCountdown {
  static const _channel = MethodChannel('gym_force/rest_countdown');

  static bool get _isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  @override
  Future<Result<void>> show({
    required DateTime startedAt,
    required DateTime endsAt,
    required String next,
  }) => _run('Showing the rest countdown', 'show', {
    'startedAt': startedAt.millisecondsSinceEpoch,
    'endsAt': endsAt.millisecondsSinceEpoch,
    'next': next,
  });

  @override
  Future<Result<void>> end() => _run('Ending the rest countdown', 'end');

  Future<Result<void>> _run(
    String operation,
    String method, [
    Map<String, Object>? arguments,
  ]) async {
    if (!_isSupported) return const Ok(null);
    try {
      await _channel.invokeMethod<void>(method, arguments);
      return const Ok(null);
    } on Object catch (error, stackTrace) {
      appLog.error(
        '$operation failed: ${error.runtimeType} → UnexpectedError',
        null,
        stackTrace,
      );
      return Err(UnexpectedError(cause: error, stackTrace: stackTrace));
    }
  }
}
