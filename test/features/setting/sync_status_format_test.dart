import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/features/setting/presentation/formatters/sync_status_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/sync/domain/entities/sync_status.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('pl');
    await initializeDateFormatting('en');
  });

  final today = DateTime(2026, 12, 14);
  // A 24-hour clock without a leading zero, as a Polish phone may show it.
  String clock(DateTime moment) =>
      '${moment.hour}:${moment.minute.toString().padLeft(2, '0')}';
  String format(SyncStatus status, {String language = 'pl'}) =>
      formatSyncStatus(
        status,
        today: today,
        l10n: lookupAppLocalizations(Locale(language)),
        clock: clock,
      );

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

  test('in the language of the app', () {
    expect(
      format(
        SyncStatus(syncedAt: DateTime(2026, 12, 13, 7, 40)),
        language: 'en',
      ),
      'Synced yesterday at 7:40',
    );
    expect(
      format(
        SyncStatus(
          error: const NetworkError(),
          syncedAt: DateTime(2026, 12, 3, 18, 15),
        ),
        language: 'en',
      ),
      'No connection, changes are waiting. Last synced 12/3 at 18:15',
    );
  });

  test('after any other failure', () {
    expect(
      format(const SyncStatus(error: UnexpectedError())),
      'Nie udało się zsynchronizować',
    );
  });
}
