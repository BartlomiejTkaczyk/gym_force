import 'package:drift/drift.dart';

/// The training plans A and B. A plan without a row has no muscle groups and
/// no exercises yet.
@DataClassName('TrainingPlanRow')
class TrainingPlans extends Table {
  /// 'A' or 'B'.
  TextColumn get id => text()();

  /// The muscle groups the plan works, e.g. "Nogi, plecy, klatka".
  TextColumn get focus => text()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ["CHECK (id IN ('A', 'B'))"];
}

/// The exercises of the plans, in the order they come in the training.
@DataClassName('PlanExerciseRow')
class PlanExercises extends Table {
  /// A UUID.
  TextColumn get id => text()();

  TextColumn get planId =>
      text().references(TrainingPlans, #id, onDelete: KeyAction.cascade)();

  /// The place in the plan, from 0.
  IntColumn get position => integer()();

  TextColumn get name => text()();

  IntColumn get sets => integer()();

  /// The repetitions of a set as typed, e.g. "10" or "8–10".
  TextColumn get reps => text()();

  /// How to do the exercise, one step per line; empty when not described.
  TextColumn get howTo => text()();

  TextColumn get videoUrl => text().nullable()();

  /// The rest between sets.
  IntColumn get restSeconds => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// The photos of the exercises, in the order of the exercise's gallery.
///
/// The picture itself is stored here, already made smaller when picked.
/// Lists read only the other columns and load a picture when it is shown.
@DataClassName('ExercisePhotoRow')
class ExercisePhotos extends Table {
  /// A UUID. A photo swapped for another gets a new id.
  TextColumn get id => text()();

  TextColumn get exerciseId =>
      text().references(PlanExercises, #id, onDelete: KeyAction.cascade)();

  /// The place in the gallery, from 0.
  IntColumn get position => integer()();

  /// What the photo shows; empty when not described.
  TextColumn get caption => text()();

  /// The picture, usually a JPEG.
  BlobColumn get image => blob()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
