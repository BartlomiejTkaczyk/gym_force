import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/shared/sync/domain/entities/sync_status.dart';

/// How the exchange of data with the account is going, in one line, e.g.
/// "Zsynchronizowano dziś o 12:03". [today] is the current day at midnight.
String formatSyncStatus(SyncStatus status, {required DateTime today}) {
  if (status.running) return 'Synchronizuję…';

  final syncedAt = status.syncedAt;
  final last = syncedAt == null
      ? null
      : 'Ostatnio ${_formatMoment(syncedAt, today: today)}';

  return switch (status.error) {
    null => switch (syncedAt) {
      null => 'Jeszcze nie zsynchronizowano',
      _ => 'Zsynchronizowano ${_formatMoment(syncedAt, today: today)}',
    },
    NetworkError() ||
    TimeoutError() => _join('Brak połączenia, zmiany czekają', last),
    UnauthorizedError() => 'Sesja wygasła. Zaloguj się ponownie',
    _ => _join('Nie udało się zsynchronizować', last),
  };
}

String _join(String problem, String? last) =>
    last == null ? problem : '$problem. $last';

/// E.g. "dziś o 12:03", "wczoraj o 7:40", "3.12 o 18:15".
String _formatMoment(DateTime moment, {required DateTime today}) {
  final day = DateTime(moment.year, moment.month, moment.day);
  final time = '${moment.hour}:${moment.minute.toString().padLeft(2, '0')}';
  final yesterday = DateTime(today.year, today.month, today.day - 1);

  if (day == today) return 'dziś o $time';
  if (day == yesterday) return 'wczoraj o $time';
  return '${moment.day}.${moment.month.toString().padLeft(2, '0')} o $time';
}
