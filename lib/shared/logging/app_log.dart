import 'package:flutter/foundation.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Shared application logger.
///
/// A global instance, so bootstrap can log before `ProviderScope` exists and
/// infrastructure can log without `Ref`. Prints to the console in debug
/// builds only.
final appLog = TalkerFlutter.init(
  settings: TalkerSettings(useConsoleLogs: kDebugMode),
);
