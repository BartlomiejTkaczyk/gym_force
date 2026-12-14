import 'package:gym_force/core/result/result.dart';

/// A row as the server holds it: the values of its columns by column name,
/// as JSON has them.
typedef RemoteRow = Map<String, Object?>;

/// The columns every table has on the server, besides those of the row.
abstract final class SyncColumns {
  /// When the row last changed on a device. The later change wins.
  static const updatedAt = 'updated_at';

  /// When the row was deleted; null for a row that exists.
  static const deletedAt = 'deleted_at';

  /// The server's number of the row's latest change. The numbers of an
  /// account grow with each change, so a device asks for those after the
  /// last one it took.
  static const serverSeq = 'server_seq';
}

/// The account's rows on the server.
abstract interface class SyncRemote {
  /// The rows changed after the change numbered [since], by table name.
  /// A table without changes is left out.
  Future<Result<Map<String, List<RemoteRow>>>> fetchChanges(int since);

  /// Stores [rows] in [table]. The server keeps its own row where that one
  /// changed later.
  Future<Result<void>> push(String table, List<RemoteRow> rows);
}
