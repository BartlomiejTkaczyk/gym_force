import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/ports/rest_chime.dart';
import 'package:gym_force/shared/logging/app_log.dart';

/// Plays `assets/sounds/rest_end.wav`, two notes of a bell, and vibrates
/// twice.
final class AudioRestChime implements RestChime {
  static const _sound = 'sounds/rest_end.wav';
  static const _betweenBuzzes = Duration(milliseconds: 600);

  /// Over music from another app, which goes quieter for the moment; on
  /// iOS also with the ring switch on silent, like a timer.
  static final _context = AudioContext(
    iOS: AudioContextIOS(
      category: AVAudioSessionCategory.playback,
      options: const {
        AVAudioSessionOptions.mixWithOthers,
        AVAudioSessionOptions.duckOthers,
      },
    ),
    android: const AudioContextAndroid(
      contentType: AndroidContentType.sonification,
      usageType: AndroidUsageType.assistanceSonification,
      audioFocus: AndroidAudioFocus.gainTransientMayDuck,
    ),
  );

  AudioPlayer? _player;

  @override
  Future<Result<void>> play() async {
    try {
      final player = _player ??= await _createPlayer();
      await Future.wait([player.play(AssetSource(_sound)), _buzz()]);
      return const Ok(null);
    } on Object catch (error, stackTrace) {
      appLog.error(
        'Playing the rest chime failed: ${error.runtimeType} → '
        'UnexpectedError',
        null,
        stackTrace,
      );
      return Err(UnexpectedError(cause: error, stackTrace: stackTrace));
    }
  }

  void dispose() {
    if (_player case final player?) unawaited(player.dispose());
  }

  static Future<AudioPlayer> _createPlayer() async {
    // On iOS the context is the app's, not the player's.
    await AudioPlayer.global.setAudioContext(_context);
    return AudioPlayer();
  }

  static Future<void> _buzz() async {
    await HapticFeedback.vibrate();
    await Future<void>.delayed(_betweenBuzzes);
    await HapticFeedback.vibrate();
  }
}
