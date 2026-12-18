import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/ports/rest_countdown.dart';
import 'package:gym_force/shared/logging/app_log.dart';

/// Shows the countdown as a Live Activity on iOS, through
/// `ios/Runner/RestCountdownChannel.swift`; its look is in
/// `ios/RestActivity/`. Before iOS 16.2, with Live Activities turned off in
/// the settings, and on other platforms it does nothing. "Pomiń" on the
/// countdown needs iOS 17.
final class LiveActivityRestCountdown implements RestCountdown {
  LiveActivityRestCountdown() {
    if (!_isSupported) return;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'skipped') _skips.add(null);
    });
  }

  static const _channel = MethodChannel('gym_force/rest_countdown');

  final _skips = StreamController<void>.broadcast();

  static bool get _isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  @override
  Future<Result<void>> show({
    required DateTime startedAt,
    required DateTime endsAt,
    required String exercise,
    required int nextSet,
    required int setCount,
  }) => _run(
    'Showing the rest countdown',
    () => _channel.invokeMethod<void>('show', {
      'startedAt': startedAt.millisecondsSinceEpoch,
      'endsAt': endsAt.millisecondsSinceEpoch,
      'exercise': exercise,
      'nextSet': nextSet,
      'setCount': setCount,
    }),
    orElse: null,
  );

  @override
  Future<Result<void>> end() => _run(
    'Ending the rest countdown',
    () => _channel.invokeMethod<void>('end'),
    orElse: null,
  );

  @override
  Stream<void> get skips => _skips.stream;

  @override
  Future<Result<DateTime?>> takeSkip() =>
      _run('Reading a skip of the rest countdown', () async {
        final at = await _channel.invokeMethod<num>('takeSkip');
        return at == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(at.round());
      }, orElse: null);

  /// Stops listening to the countdown.
  void dispose() {
    if (_isSupported) _channel.setMethodCallHandler(null);
    unawaited(_skips.close());
  }

  /// The result of [action], or [orElse] where there is no countdown.
  Future<Result<T>> _run<T>(
    String operation,
    Future<T> Function() action, {
    required T orElse,
  }) async {
    if (!_isSupported) return Ok(orElse);
    try {
      return Ok(await action());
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
