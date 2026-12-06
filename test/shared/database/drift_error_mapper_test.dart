import 'package:drift/drift.dart'
    show
        ApplyInterceptorConnection,
        CouldNotRollBackException,
        DatabaseConnection,
        QueryExecutor,
        QueryInterceptor;
import 'package:drift/isolate.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_error_mapper.dart';

void main() {
  AppDatabase openInMemory() {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    return database;
  }

  /// Opens a database whose queries run in a background isolate.
  Future<AppDatabase> openInBackground(
    DatabaseConnection Function() open,
  ) async {
    final isolate = await DriftIsolate.spawn(open);
    addTearDown(isolate.shutdownAll);
    final database = AppDatabase(await isolate.connect());
    addTearDown(database.close);
    return database;
  }

  /// Runs [setup], then [failing], and returns what the mapper makes of the
  /// error that [failing] throws.
  Future<AppError?> mapErrorOf(
    AppDatabase database, {
    List<String> setup = const [],
    required String failing,
  }) async {
    for (final statement in setup) {
      await database.customStatement(statement);
    }
    try {
      await database.customStatement(failing);
    } catch (error, stackTrace) {
      return mapDriftError(error, stackTrace);
    }
    fail('The statement did not throw.');
  }

  /// Matches an error of type [T] that keeps the database exception.
  Matcher fromDatabase<T extends AppError>() => isA<T>()
      .having((error) => error.cause, 'cause', isA<SqliteException>())
      .having((error) => error.stackTrace, 'stackTrace', isNotNull);

  const duplicateSetup = [
    'CREATE TABLE items (name TEXT UNIQUE)',
    "INSERT INTO items VALUES ('a')",
  ];
  const duplicateInsert = "INSERT INTO items VALUES ('a')";

  test('a broken constraint becomes a ConstraintViolationError', () async {
    final error = await mapErrorOf(
      openInMemory(),
      setup: duplicateSetup,
      failing: duplicateInsert,
    );

    expect(error, fromDatabase<ConstraintViolationError>());
  });

  test('a full database becomes a StorageFullError', () async {
    final error = await mapErrorOf(
      openInMemory(),
      setup: ['CREATE TABLE blobs (data BLOB)', 'PRAGMA max_page_count = 2'],
      failing: 'INSERT INTO blobs VALUES (zeroblob(1000000))',
    );

    expect(error, fromDatabase<StorageFullError>());
  });

  test('any other database failure becomes a StorageError', () async {
    final error = await mapErrorOf(
      openInMemory(),
      setup: ['PRAGMA query_only = ON'],
      failing: 'CREATE TABLE items (name TEXT)',
    );

    expect(error, fromDatabase<StorageError>());
  });

  test('a bug in a query is not mapped', () async {
    final error = await mapErrorOf(
      openInMemory(),
      failing: 'SELECT * FROM missing_table',
    );

    expect(error, isNull);
  });

  test('a database error from a background isolate is mapped', () async {
    final database = await openInBackground(
      () => DatabaseConnection(NativeDatabase.memory()),
    );

    final error = await mapErrorOf(
      database,
      setup: duplicateSetup,
      failing: duplicateInsert,
    );

    expect(error, fromDatabase<ConstraintViolationError>());
  });

  test(
    'an unrecognised exception from a background isolate is not mapped',
    () async {
      final database = await openInBackground(
        () =>
            DatabaseConnection(NativeDatabase.memory())
                .interceptWith(_ThrowingInterceptor()),
      );

      final error = await mapErrorOf(database, failing: 'SELECT 1');

      expect(error, isNull);
    },
  );

  test('a failed rollback becomes a StorageError', () {
    final rollback = CouldNotRollBackException(
      StateError('cause'),
      StackTrace.empty,
      StateError('rollback'),
    );
    final stackTrace = StackTrace.current;

    expect(
      mapDriftError(rollback, stackTrace),
      isA<StorageError>()
          .having((error) => error.cause, 'cause', same(rollback))
          .having((error) => error.stackTrace, 'stackTrace', same(stackTrace)),
    );
  });

  test('an AppError is passed on unchanged', () {
    const original = StorageError();

    expect(mapDriftError(original, StackTrace.current), same(original));
  });

  test('an unrecognised exception is not mapped', () {
    expect(mapDriftError(StateError('unknown'), StackTrace.current), isNull);
  });
}

/// Fails every statement with an error that is not a database error.
class _ThrowingInterceptor extends QueryInterceptor {
  @override
  Future<void> runCustom(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) => throw StateError('not a database error');
}
