import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_provider.g.dart';

/// The current calendar day, at midnight local time.
///
/// Changes when the day does: at midnight, or when the app comes back to the
/// screen on a later day.
@Riverpod(keepAlive: true)
DateTime today(Ref ref) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final tomorrow = DateTime(now.year, now.month, now.day + 1);

  final atMidnight = Timer(tomorrow.difference(now), ref.invalidateSelf);
  // Timers do not run while the app is in the background.
  final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(() {
    atMidnight.cancel();
    lifecycle.dispose();
  });

  return today;
}
