import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';

part 'session_plan.freezed.dart';

/// A set done in an earlier training.
@freezed
abstract class PastSet with _$PastSet {
  const factory PastSet({
    required double weightKg,
    required int reps,

    /// Null when it was not rated.
    SetRating? rating,
  }) = _PastSet;
}

/// An exercise as it was done in an earlier training.
@freezed
abstract class PastExercise with _$PastExercise {
  const factory PastExercise({
    required DateTime date,

    /// In the order they were done.
    required List<PastSet> sets,
  }) = _PastExercise;
}

/// An exercise of a plan, as the training screen shows it.
@freezed
abstract class SessionExercise with _$SessionExercise {
  const factory SessionExercise({
    required String id,
    required String name,
    required int sets,

    /// The repetitions of a set as typed in the plan, e.g. "10" or "8–10".
    required String reps,

    /// How to do the exercise, step by step; empty when not described.
    @Default([]) List<String> steps,
    String? videoUrl,

    /// The rest after each set but the last.
    required int restSeconds,

    /// What each photo shows, in the order of the gallery.
    @Default([]) List<String> photoCaptions,

    /// The earlier trainings with this exercise, the latest first.
    @Default([]) List<PastExercise> history,
  }) = _SessionExercise;

  const SessionExercise._();

  /// The set at [index] as it was done last time, or the last set done
  /// then when there were fewer; null for an exercise never done.
  PastSet? lastTimeSet(int index) {
    final sets = history.firstOrNull?.sets ?? const [];
    if (sets.isEmpty) return null;
    return index < sets.length ? sets[index] : sets.last;
  }
}

/// A training plan to choose on the training screen.
@freezed
abstract class SessionPlan with _$SessionPlan {
  const factory SessionPlan({
    /// 'A' or 'B'.
    required String letter,

    /// The muscle groups, e.g. "Nogi, plecy, klatka"; empty when not set.
    required String focus,

    /// In the order they come in the training.
    required List<SessionExercise> exercises,

    /// The day the plan was last done; null when it never was.
    DateTime? lastDate,
  }) = _SessionPlan;

  const SessionPlan._();

  /// "Trening A" or "Trening B".
  String get name => 'Trening $letter';
}
