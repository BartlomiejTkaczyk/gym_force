import 'package:drift/drift.dart' show DatabaseConnection, Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/kpi/infrastructure/repositories/drift_training_history_repository.dart';
import 'package:gym_force/shared/database/app_database.dart';

void main() {
  late AppDatabase database;

  setUp(
    () => database = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    ),
  );
  tearDown(() => database.close());

  test('tells an extra training from one of the week', () async {
    await database.batch(
      (batch) => batch.insertAll(database.trainingLogs, [
        TrainingLogsCompanion.insert(
          id: 'planned',
          trainingDate: DateTime(2026, 12, 14),
          status: 'done',
        ),
        TrainingLogsCompanion.insert(
          id: 'extra',
          trainingDate: DateTime(2026, 12, 17),
          status: 'done',
          isExtra: const Value(true),
        ),
      ]),
    );

    final history = await DriftTrainingHistoryRepository(database)
        .watch()
        .first;

    expect(
      [for (final training in history.trainings) training.isExtra],
      [false, true],
    );
  });
}
