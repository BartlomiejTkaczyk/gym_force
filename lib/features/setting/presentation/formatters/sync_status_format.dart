import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/sync/domain/entities/sync_status.dart';
import 'package:intl/intl.dart';

/// How the exchange of data with the account is going, in one line, e.g.
/// "Synced today at 12:03". [today] is the current day at midnight;
/// [clock] gives the time of a moment as the phone shows times.
String formatSyncStatus(
  SyncStatus status, {
  required DateTime today,
  required AppLocalizations l10n,
  required String Function(DateTime moment) clock,
}) {
  if (status.running) return l10n.settingSyncRunning;

  String moment(DateTime at) => _formatMoment(at, today, l10n, clock);
  final syncedAt = status.syncedAt;
  final last = syncedAt == null ? null : l10n.settingSyncLast(moment(syncedAt));
  String withLast(String problem) =>
      last == null ? problem : l10n.settingSyncProblemWithLast(problem, last);

  return switch (status.error) {
    null => switch (syncedAt) {
      null => l10n.settingSyncNever,
      _ => l10n.settingSyncDone(moment(syncedAt)),
    },
    NetworkError() || TimeoutError() => withLast(l10n.settingSyncOffline),
    UnauthorizedError() => l10n.settingSyncSessionExpired,
    _ => withLast(l10n.settingSyncFailed),
  };
}

/// E.g. "today at 12:03", "yesterday at 7:40", "12/3 at 18:15".
String _formatMoment(
  DateTime moment,
  DateTime today,
  AppLocalizations l10n,
  String Function(DateTime moment) clock,
) {
  final day = DateTime(moment.year, moment.month, moment.day);
  final time = clock(moment);
  final yesterday = DateTime(today.year, today.month, today.day - 1);

  if (day == today) return l10n.settingSyncTodayAt(time);
  if (day == yesterday) return l10n.settingSyncYesterdayAt(time);
  return l10n.settingSyncDateAt(
    DateFormat.Md(l10n.localeName).format(moment),
    time,
  );
}
