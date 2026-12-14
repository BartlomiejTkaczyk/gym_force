import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/database/drift_error_mapper.dart';
import 'package:gym_force/shared/logging/app_log.dart';
import 'package:gym_force/shared/sync/domain/ports/sync_remote.dart';
import 'package:gym_force/shared/sync/infrastructure/drift_sync_store.dart';

/// One exchange of rows between the device and the account on the server.
///
/// The local database stays the source of truth for the app: the exchange
/// runs beside it and the screens see its outcome as ordinary changes of
/// the tables. For each row the later change wins.
class SyncEngine {
  SyncEngine({
    required this._store,
    required this._remote,
    this._now = DateTime.now,
  });

  final DriftSyncStore _store;
  final SyncRemote _remote;
  final DateTime Function() _now;

  /// How many rows go to the server in one request.
  static const _pushSize = 500;

  /// Takes what changed in [accountId] on the server, then sends what
  /// changed here. Gives the time it ended.
  ///
  /// Taking first settles the rows changed on both sides before anything is
  /// sent. An exchange that fails midway loses nothing: what was not sent
  /// stays queued, and what was not stored is asked for again.
  Future<Result<DateTime>> synchronize(String accountId) async {
    try {
      await _store.bind(accountId);
      await _pull();
      await _push();
      final endedAt = _now();
      await _store.markSynced(endedAt);
      return Ok(endedAt);
    } on AppError catch (error) {
      // Logged where it was caught.
      return Err(error);
    } on Object catch (error, stackTrace) {
      final appError =
          mapDriftError(error, stackTrace) ??
          UnexpectedError(cause: error, stackTrace: stackTrace);
      // The type only: the message may contain stored data.
      appLog.error(
        'Synchronisation failed: ${error.runtimeType} → '
        '${appError.runtimeType}',
        null,
        stackTrace,
      );
      return Err(appError);
    }
  }

  Future<void> _pull() async {
    final since = await _store.readPulledSeq();
    final changes = _valueOf(await _remote.fetchChanges(since));
    if (changes.isEmpty) return;

    final changed = await _store.applyRemote(changes);
    // Often none: what the device sent comes back once, unchanged.
    if (changed > 0) {
      appLog.info('Synchronisation: $changed rows changed from the server');
    }
  }

  Future<void> _push() async {
    var sent = 0;
    // A table before those pointing at it, so the server never shows a row
    // without the row it needs.
    for (final table in _store.tables) {
      final changes = await _store.readChanges(table);
      for (var start = 0; start < changes.length; start += _pushSize) {
        final end = start + _pushSize;
        final part = changes.sublist(
          start,
          end < changes.length ? end : changes.length,
        );
        final rows = await _store.readRows(table, part);
        _valueOf(await _remote.push(table, rows));
        await _store.clearChanges(part);
        sent += part.length;
      }
    }
    if (sent > 0) appLog.info('Synchronisation: $sent rows sent');
  }

  /// The value of [result]; its error is thrown, to end the exchange.
  static T _valueOf<T>(Result<T> result) => switch (result) {
    Ok(:final value) => value,
    Err(:final error) => throw error,
  };
}
