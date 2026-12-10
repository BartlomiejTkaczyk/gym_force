import 'dart:typed_data';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:health_force_mockup/features/training/domain/entities/training_session.dart';
import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';

/// What is done in the trainings: the plan chosen for each, the sets saved
/// in it, and the plans to choose from.
abstract interface class TrainingSessionRepository {
  /// The plans A and B with their exercises, now and after every change.
  /// Each knows the day of the last training before [today] with a set
  /// saved in it.
  Stream<List<SessionPlan>> watchPlans(DateTime today);

  /// The session of the training on [date], now and after every change;
  /// null until a plan is chosen for it. Each exercise comes with the last
  /// three earlier trainings with a set of it saved.
  Stream<TrainingSession?> watchSession(DateTime date);

  /// Stores [plan] as the one chosen for the training on [date], at its
  /// first exercise. Gives a conflict unless the training is going on and
  /// has no plan chosen yet, or this one; a plan once chosen stays, with
  /// the sets saved in it.
  Future<Result<void>> choosePlan(DateTime date, SessionPlan plan);

  /// Stores [exerciseId] as the exercise open in the session [sessionId].
  Future<Result<void>> saveOpenExercise(String sessionId, String exerciseId);

  /// Stores the result of the set at [index] of the exercise [exerciseId]
  /// in the session [sessionId], saved at [savedAt], with the end of the
  /// rest after it; [restEndsAt] is null for a set without a rest. How the
  /// set felt stays as stored, and so do the other sets.
  Future<Result<void>> saveSet(
    String sessionId,
    String exerciseId,
    int index, {
    required double weightKg,
    required int reps,
    required DateTime savedAt,
    required DateTime? restEndsAt,
  });

  /// Stores how the set at [index] of the exercise [exerciseId] in the
  /// session [sessionId] felt, and nothing else of it. Gives a conflict
  /// when no result of the set is stored.
  Future<Result<void>> saveRating(
    String sessionId,
    String exerciseId,
    int index,
    SetRating rating,
  );

  /// Stores when the rest after the set at [index] of the exercise
  /// [exerciseId] in the session [sessionId] ends, and nothing else of it.
  /// Gives a conflict when no result of the set is stored.
  Future<Result<void>> saveRestEnd(
    String sessionId,
    String exerciseId,
    int index,
    DateTime endsAt,
  );

  /// The picture of the photo [photoId]; null when there is none.
  Future<Result<Uint8List?>> readPhotoImage(String photoId);
}
