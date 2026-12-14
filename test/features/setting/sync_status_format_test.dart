import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/features/setting/presentation/formatters/sync_status_format.dart';
import 'package:gym_force/shared/sync/domain/entities/sync_status.dart';

void main() {
  final today = DateTime(2026, 12, 14);
  String format(SyncStatus status) => formatSyncStatus(status, today: today);

  test('before the first exchange', () {
    expect(format(const SyncStatus()), 'Jeszcze nie zsynchronizowano');
  });

  test('while an exchange is running', () {
    expect(
      format(SyncStatus(running: true, syncedAt: DateTime(2026, 12, 14, 9))),
      'Synchronizuję…',
    );
  });

  test('after an exchange today, yesterday and earlier', () {
    expect(
      format(SyncStatus(syncedAt: DateTime(2026, 12, 14, 12, 3))),
      'Zsynchronizowano dziś o 12:03',
    );
    expect(
      format(SyncStatus(syncedAt: DateTime(2026, 12, 13, 7, 40))),
      'Zsynchronizowano wczoraj o 7:40',
    );
    expect(
      format(SyncStatus(syncedAt: DateTime(2026, 12, 3, 18, 15))),
      'Zsynchronizowano 3.12 o 18:15',
    );
  });

  test('without a connection, with the last exchange if there was one', () {
    expect(
      format(const SyncStatus(error: NetworkError())),
      'Brak połączenia, zmiany czekają',
    );
    expect(
      format(
        SyncStatus(
          error: const TimeoutError(),
          syncedAt: DateTime(2026, 12, 14, 12, 3),
        ),
      ),
      'Brak połączenia, zmiany czekają. Ostatnio dziś o 12:03',
    );
  });

  test('with a session that ended', () {
    expect(
      format(const SyncStatus(error: UnauthorizedError())),
      'Sesja wygasła. Zaloguj się ponownie',
    );
  });

  test('after any other failure', () {
    expect(
      format(const SyncStatus(error: UnexpectedError())),
      'Nie udało się zsynchronizować',
    );
  });
}
