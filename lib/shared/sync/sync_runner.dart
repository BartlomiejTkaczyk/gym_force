import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/account/di/account_repository_provider.dart';
import 'package:gym_force/shared/sync/di/sync_providers.dart';
import 'package:gym_force/shared/sync/domain/entities/sync_status.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_runner.g.dart';

/// Decides when the device exchanges its data with the account, and tells
/// how the exchange is going.
///
/// While the user is signed in, an exchange runs when the app starts or
/// comes back to the screen, a moment after the data changes here, and when
/// asked for. A failed one is tried again later, each time after a longer
/// wait. Signed out, or in a build without a Supabase project, nothing runs.
///
/// Bootstrap reads this provider once to start it.
@Riverpod(keepAlive: true)
class SyncRunner extends _$SyncRunner {
  /// How long the data must stay unchanged before it is sent, so a run of
  /// quick changes goes in one exchange.
  static const _quietTime = Duration(seconds: 3);

  static const _firstRetry = Duration(seconds: 30);
  static const _longestRetry = Duration(minutes: 15);

  Timer? _timer;
  bool _running = false;

  /// Whether the data changed while an exchange was running.
  bool _changedMeanwhile = false;
  Duration _retry = _firstRetry;

  @override
  SyncStatus build() {
    final engine = ref.watch(syncEngineProvider);
    final accounts = ref.watch(accountRepositoryProvider);
    if (engine == null || accounts == null) return const SyncStatus();

    final store = ref.watch(syncStoreProvider);
    // Also emits the account known at the start.
    final signIns = accounts.watch().listen((account) {
      if (account == null) {
        _timer?.cancel();
      } else {
        _schedule(Duration.zero);
      }
    });
    final writes = store.watchWrites().listen((_) => _schedule(_quietTime));
    // Timers do not run while the app is in the background.
    final lifecycle = AppLifecycleListener(
      onResume: () => _schedule(Duration.zero),
    );
    ref.onDispose(() {
      _timer?.cancel();
      signIns.cancel();
      writes.cancel();
      lifecycle.dispose();
    });

    unawaited(_showLastExchange());
    return const SyncStatus();
  }

  /// Exchanges the data now. Does nothing while signed out; asked for
  /// during an exchange, it runs once more after it.
  Future<void> run() async {
    final engine = ref.read(syncEngineProvider);
    final account = ref.read(accountRepositoryProvider)?.current;
    if (engine == null || account == null) return;
    if (_running) {
      _changedMeanwhile = true;
      return;
    }

    _running = true;
    _timer?.cancel();
    state = state.copyWith(running: true);
    final result = await engine.synchronize(account.id);
    _running = false;
    if (!ref.mounted) return;

    switch (result) {
      case Ok(:final value):
        state = SyncStatus(syncedAt: value);
        _retry = _firstRetry;
      case Err(:final error):
        state = state.copyWith(running: false, error: error);
        // Without a valid session a retry fails the same way; the next
        // sign-in starts an exchange.
        if (error is! UnauthorizedError) {
          _schedule(_retry);
          _retry = _retry * 2 < _longestRetry ? _retry * 2 : _longestRetry;
        }
    }
    if (_changedMeanwhile) {
      _changedMeanwhile = false;
      _schedule(_quietTime);
    }
  }

  /// Runs an exchange after [delay], in place of one already waiting.
  void _schedule(Duration delay) {
    _timer?.cancel();
    _timer = Timer(delay, run);
  }

  /// Shows when the last exchange ended, remembered from earlier runs of
  /// the app.
  Future<void> _showLastExchange() async {
    final DateTime? syncedAt;
    try {
      syncedAt = await ref.read(syncStoreProvider).readSyncedAt();
    } on Object {
      // Only a caption is missing; the next exchange sets it.
      return;
    }
    if (ref.mounted && syncedAt != null && state.syncedAt == null) {
      state = state.copyWith(syncedAt: syncedAt);
    }
  }
}
