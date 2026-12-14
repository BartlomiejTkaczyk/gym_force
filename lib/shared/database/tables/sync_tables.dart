import 'package:drift/drift.dart';

/// What synchronisation keeps on this device. Holds one row at most: there is
/// none until an account is first signed in.
///
/// Not sent to the server, like [SyncChanges].
@DataClassName('SyncStateRow')
class SyncStates extends Table {
  /// Always 1: the device is bound to one account at a time.
  IntColumn get id => integer().withDefault(const Constant(1))();

  /// The account the rows are exchanged with. It stays after signing out, so
  /// what changes meanwhile goes to it later.
  TextColumn get accountId => text()();

  /// True only inside the transaction that stores rows taken from the
  /// server: the change triggers stay quiet then.
  BoolColumn get applyingRemote =>
      boolean().withDefault(const Constant(false))();

  /// The server's number of the latest change taken from it.
  IntColumn get pulledSeq => integer().withDefault(const Constant(0))();

  /// When the last exchange ended well; null before the first one.
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}

/// The rows changed on this device and not sent yet, one entry per row
/// whatever was done to it. Written by the triggers of the synced tables.
@DataClassName('SyncChangeRow')
class SyncChanges extends Table {
  /// Never given twice: a row changed again gets a new entry, so sending
  /// the older state does not clear the newer change.
  IntColumn get id => integer().autoIncrement()();

  /// The SQL name of the table the row is in.
  TextColumn get changedTable => text()();

  /// The row's primary key as a JSON array, in the order of the key columns.
  TextColumn get rowKey => text()();

  /// When the row last changed. For a row that is gone, when it was deleted.
  DateTimeColumn get changedAt => dateTime()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {changedTable, rowKey},
  ];
}
