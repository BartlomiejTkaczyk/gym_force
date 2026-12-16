import 'package:gym_force/features/training/domain/ports/rest_chime.dart';
import 'package:gym_force/features/training/infrastructure/adapters/audio_rest_chime.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'rest_chime_provider.g.dart';

/// Tells the user in the app that a rest has ended.
@Riverpod(keepAlive: true)
RestChime restChime(Ref ref) {
  final chime = AudioRestChime();
  ref.onDispose(chime.dispose);
  return chime;
}
