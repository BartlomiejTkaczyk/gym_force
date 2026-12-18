import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'developer_mode_provider.g.dart';

/// Whether developer mode is on: Profile then shows the way to the
/// developer's screen. Kept in memory only, so it is off again after the
/// app starts anew.
@Riverpod(keepAlive: true)
class DeveloperMode extends _$DeveloperMode {
  @override
  bool build() => false;

  void turnOn() => state = true;
}
