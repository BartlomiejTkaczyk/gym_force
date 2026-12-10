import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:health_force_mockup/features/training/domain/entities/training_session.dart';
import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:health_force_mockup/features/training/domain/repositories/training_session_repository.dart';
import 'package:health_force_mockup/features/training/infrastructure/mappers/training_session_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Reads what is done in the trainings from the local database and keeps
/// it there. The plans come from the tables the training settings use.
class DriftTrainingSessionRepository implements TrainingSessionRepository {
  const DriftTrainingSessionRepository(this._database);

  final AppDatabase _database;

  static const _date = CalendarDateConverter();

  /// How many earlier trainings an exercise shows.
  static const _historyLength = 3;

  @override
  Stream<List<SessionPlan>> watchPlans(DateTime today) => _watch({
    _database.trainingPlans,
    _database.planExercises,
    _database.exercisePhotos,
    _database.trainingLogs,
    _database.trainingSetsLog,
  }, () => _readPlans(today));

  @override
  Stream<TrainingSession?> watchSession(DateTime date) => _watch({
    _database.trainingLogs,
    _database.trainingSetsLog,
    _database.trainingPlans,
    _database.planExercises,
    _database.exercisePhotos,
  }, () => _readSession(date));

  @override
  Future<Result<void>> choosePlan(DateTime date, SessionPlan plan) => runDrift(
    () => _database.transaction(() async {
      final logs = _database.trainingLogs;
      final log = await (_database.select(
        logs,
      )..where((row) => row.trainingDate.equalsValue(date))).getSingleOrNull();
      // Only a training going on gets a plan.
      if (log == null || log.status != WeekTrainingStatus.active.name) {
        throw const ConflictError();
      }
      // Asked twice for the same plan, as by a double tap.
      if (log.planId == plan.letter) return;
      // Chosen once: another plan would part the training from its sets.
      if (log.planId != null) throw const ConflictError();

      await (_database.update(
        logs,
      )..where((row) => row.id.equals(log.id))).write(
        TrainingLogsCompanion(
          planId: Value(plan.letter),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }),
  );

  @override
  Future<Result<void>> saveOpenExercise(String sessionId, String exerciseId) =>
      runDrift(
        () =>
            (_database.update(
              _database.trainingLogs,
            )..where((row) => row.id.equals(sessionId))).write(
              TrainingLogsCompanion(
                openExerciseId: Value(exerciseId),
                updatedAt: Value(DateTime.now()),
              ),
            ),
      );

  @override
  Future<Result<void>> saveSet(
    String sessionId,
    String exerciseId,
    int index, {
    required double weightKg,
    required int reps,
    required DateTime savedAt,
    required DateTime? restEndsAt,
  }) => runDrift(
    // The rating is left out, so a set stored before keeps its own.
    () => _database
        .into(_database.trainingSetsLog)
        .insertOnConflictUpdate(
          TrainingSetsLogCompanion.insert(
            trainingLogId: sessionId,
            exerciseId: exerciseId,
            position: index,
            weightGrams: (weightKg * 1000).round(),
            reps: reps,
            savedAt: savedAt,
            restEndsAt: Value(restEndsAt),
            updatedAt: Value(DateTime.now()),
          ),
        ),
  );

  @override
  Future<Result<void>> saveRating(
    String sessionId,
    String exerciseId,
    int index,
    SetRating rating,
  ) => _changeSet(
    sessionId,
    exerciseId,
    index,
    TrainingSetsLogCompanion(rating: Value(rating.name)),
  );

  @override
  Future<Result<void>> saveRestEnd(
    String sessionId,
    String exerciseId,
    int index,
    DateTime endsAt,
  ) => _changeSet(
    sessionId,
    exerciseId,
    index,
    TrainingSetsLogCompanion(restEndsAt: Value(endsAt)),
  );

  /// Writes [change] to the one stored set it is about; a conflict when
  /// that set is not stored.
  Future<Result<void>> _changeSet(
    String sessionId,
    String exerciseId,
    int index,
    TrainingSetsLogCompanion change,
  ) => runDrift(() async {
    final sets = _database.trainingSetsLog;
    final changed =
        await (_database.update(sets)..where(
              (row) =>
                  row.trainingLogId.equals(sessionId) &
                  row.exerciseId.equals(exerciseId) &
                  row.position.equals(index),
            ))
            .write(change.copyWith(updatedAt: Value(DateTime.now())));
    if (changed == 0) throw const ConflictError();
  });

  @override
  Future<Result<Uint8List?>> readPhotoImage(String photoId) => runDrift(() {
    final photos = _database.exercisePhotos;
    final query = _database.selectOnly(photos)
      ..addColumns([photos.image])
      ..where(photos.id.equals(photoId));
    return query.map((row) => row.read(photos.image)).getSingleOrNull();
  });

  /// [read] now and again after every change to [tables].
  Stream<T> _watch<T>(
    Set<ResultSetImplementation<dynamic, dynamic>> tables,
    Future<T> Function() read,
  ) => _database
      .customSelect('SELECT 1', readsFrom: tables)
      .watch()
      .asyncMap((_) => read())
      .mapDriftErrors();

  Future<List<SessionPlan>> _readPlans(DateTime today) async {
    final plans = await _database.select(_database.trainingPlans).get();
    final focusOf = {for (final plan in plans) plan.id: plan.focus};
    final exercises = await (_database.select(
      _database.planExercises,
    )..orderBy([(row) => OrderingTerm.asc(row.position)])).get();
    final photos = await _readPhotos([
      for (final exercise in exercises) exercise.id,
    ]);
    final lastDates = await _readLastDates(today);

    return [
      for (final letter in SessionPlan.letters)
        SessionPlan(
          letter: letter,
          focus: focusOf[letter] ?? '',
          exercises: [
            for (final exercise in exercises)
              if (exercise.planId == letter)
                exercise.toSessionExercise(
                  photos: photos[exercise.id] ?? const [],
                  history: const [],
                ),
          ],
          lastDate: lastDates[letter],
        ),
    ];
  }

  Future<TrainingSession?> _readSession(DateTime date) async {
    final log = await (_database.select(
      _database.trainingLogs,
    )..where((row) => row.trainingDate.equalsValue(date))).getSingleOrNull();
    final planId = log?.planId;
    if (log == null || planId == null) return null;

    final plan = await (_database.select(
      _database.trainingPlans,
    )..where((row) => row.id.equals(planId))).getSingleOrNull();
    final exercises =
        await (_database.select(_database.planExercises)
              ..where((row) => row.planId.equals(planId))
              ..orderBy([(row) => OrderingTerm.asc(row.position)]))
            .get();
    final exerciseIds = [for (final exercise in exercises) exercise.id];
    final photos = await _readPhotos(exerciseIds);
    final history = await _readHistory(exerciseIds, before: date);
    final setsByExercise = <String, List<TrainingSetsLogRow>>{};
    for (final set in await (_database.select(
      _database.trainingSetsLog,
    )..where((row) => row.trainingLogId.equals(log.id))).get()) {
      setsByExercise.putIfAbsent(set.exerciseId, () => []).add(set);
    }

    return log.toSession(
      plan: SessionPlan(
        letter: planId,
        focus: plan?.focus ?? '',
        exercises: [
          for (final exercise in exercises)
            exercise.toSessionExercise(
              photos: photos[exercise.id] ?? const [],
              history: history[exercise.id] ?? const [],
            ),
        ],
      ),
      setsByExercise: setsByExercise,
    );
  }

  /// The photos of [exerciseIds] by exercise, in the order of each gallery,
  /// without their pictures.
  Future<Map<String, List<SessionPhoto>>> _readPhotos(
    List<String> exerciseIds,
  ) async {
    final photos = _database.exercisePhotos;
    final query = _database.selectOnly(photos)
      ..addColumns([photos.id, photos.exerciseId, photos.caption])
      ..where(photos.exerciseId.isIn(exerciseIds))
      ..orderBy([OrderingTerm.asc(photos.position)]);
    final byExercise = <String, List<SessionPhoto>>{};
    for (final row in await query.get()) {
      byExercise
          .putIfAbsent(row.read(photos.exerciseId)!, () => [])
          .add(
            SessionPhoto(
              id: row.read(photos.id)!,
              caption: row.read(photos.caption)!,
            ),
          );
    }
    return byExercise;
  }

  /// For each of [exerciseIds], the last trainings before [before] with a
  /// set of it saved, the latest first.
  Future<Map<String, List<PastExercise>>> _readHistory(
    List<String> exerciseIds, {
    required DateTime before,
  }) async {
    if (exerciseIds.isEmpty) return const {};

    // Only the sets of the last days of each exercise are read. Written
    // out, as the query builder cannot filter on a window function.
    final query = _database.customSelect(
      '''
      SELECT * FROM (
        SELECT s.*, l.training_date AS day,
          DENSE_RANK() OVER (
            PARTITION BY s.exercise_id ORDER BY l.training_date DESC
          ) AS day_rank
        FROM training_sets_log s
        INNER JOIN training_logs l ON l.id = s.training_log_id
        WHERE s.exercise_id IN (${List.filled(exerciseIds.length, '?').join(', ')})
          AND l.training_date < ?
      )
      WHERE day_rank <= ?
      ORDER BY day DESC, position''',
      variables: [
        for (final id in exerciseIds) Variable.withString(id),
        Variable.withString(_date.toSql(before)),
        Variable.withInt(_historyLength),
      ],
    );

    // By exercise, then by day, in the order the rows come.
    final byExercise = <String, Map<DateTime, List<PastSet>>>{};
    for (final row in await query.get()) {
      final set = _database.trainingSetsLog.map(row.data);
      final date = _date.fromSql(row.read<String>('day'));
      byExercise
          .putIfAbsent(set.exerciseId, () => {})
          .putIfAbsent(date, () => [])
          .add(set.toPastSet());
    }
    return {
      for (final MapEntry(key: exerciseId, value: days) in byExercise.entries)
        exerciseId: [
          for (final MapEntry(key: date, value: sets) in days.entries)
            PastExercise(date: date, sets: sets),
        ],
    };
  }

  /// For each plan, the day of the last training before [today] with a set
  /// saved in it.
  Future<Map<String, DateTime>> _readLastDates(DateTime today) async {
    final logs = _database.trainingLogs;
    final sets = _database.trainingSetsLog;
    final last = logs.trainingDate.max();
    final query = _database.selectOnly(logs)
      ..addColumns([logs.planId, last])
      ..where(
        logs.planId.isNotNull() &
            logs.trainingDate.isSmallerThanValue(_date.toSql(today)) &
            existsQuery(
              _database.select(sets)
                ..where((set) => set.trainingLogId.equalsExp(logs.id)),
            ),
      )
      ..groupBy([logs.planId]);
    return {
      for (final row in await query.get())
        if ((row.read(logs.planId), row.read(last)) case (
          final planId?,
          final date?,
        ))
          planId: _date.fromSql(date),
    };
  }
}
