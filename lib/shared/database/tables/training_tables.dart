import 'package:drift/drift.dart';
import 'package:gym_force/shared/database/converters/calendar_date_converter.dart';
import 'package:gym_force/shared/database/tables/plan_tables.dart';

/// The training plan of each week that was set. A week without a row follows
/// the latest week set before it.
@DataClassName('WeeklyTrainingScheduleRow')
class WeeklyTrainingSchedules extends Table {
  /// The Monday the week starts on.
  TextColumn get weekStartDate => text().map(const CalendarDateConverter())();

  /// How many trainings the week has, with or without a day.
  IntColumn get trainingCount => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {weekStartDate};
}

/// The days of a week with a training, each with its own start time.
@DataClassName('ScheduledTrainingDayRow')
class ScheduledTrainingDays extends Table {
  TextColumn get weekStartDate => text()
      .references(
        WeeklyTrainingSchedules,
        #weekStartDate,
        onDelete: KeyAction.cascade,
      )
      .map(const CalendarDateConverter())();

  /// [DateTime.monday] (1) to [DateTime.sunday] (7).
  IntColumn get weekday => integer()();

  IntColumn get startMinuteOfDay => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {weekStartDate, weekday};
}

/// What became of the trainings, one row per day whose training is going
/// on, done or missed, with the plan chosen for it. A training day without
/// a row has its training still ahead. Moved to another day, a training
/// takes its row along; one back in the plan loses it, with its sets.
@DataClassName('TrainingLogRow')
class TrainingLogs extends Table {
  /// A UUID. The date is not the key, as a training moved to another day
  /// keeps its row and sets.
  TextColumn get id => text()();

  /// The day of the training. Not unique in the table, so that two
  /// trainings can swap days; the week plan keeps one a day.
  TextColumn get trainingDate => text().map(const CalendarDateConverter())();

  /// The name of what it is set to: `active` while it is going on, `done`
  /// or `missed`.
  TextColumn get status => text()();

  /// When it was started; null for one set done or missed without a start.
  DateTimeColumn get startedAt => dateTime().nullable()();

  /// When it was ended or set done.
  DateTimeColumn get finishedAt => dateTime().nullable()();

  /// 'A' or 'B'; null until a plan is chosen for it.
  TextColumn get planId => text().nullable()();

  /// The exercise shown on the training screen; null for the first one.
  TextColumn get openExerciseId => text().nullable()();

  /// Whether it is an extra training: one done on a day the plan of its
  /// week has no training on. It is not one of the trainings of the week.
  BoolColumn get isExtra => boolean().withDefault(const Constant(false))();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ["CHECK (plan_id IN ('A', 'B'))"];
}

/// The sets saved in the trainings, one row per set with a result.
@DataClassName('TrainingSetsLogRow')
class TrainingSetsLog extends Table {
  TextColumn get trainingLogId =>
      text().references(TrainingLogs, #id, onDelete: KeyAction.cascade)();

  /// An exercise removed from its plan takes its sets with it.
  TextColumn get exerciseId =>
      text().references(PlanExercises, #id, onDelete: KeyAction.cascade)();

  /// The place of the set in the exercise, from 0.
  IntColumn get position => integer()();

  /// 80 kg is 80000.
  IntColumn get weightGrams => integer()();

  IntColumn get reps => integer()();

  /// How it felt: `easy`, `right` or `hard`; null until the user says.
  TextColumn get rating => text().nullable()();

  /// When the result was saved; the rest after the set starts then.
  DateTimeColumn get savedAt => dateTime()();

  /// When the rest after the set ends or ended; null after the last set.
  DateTimeColumn get restEndsAt => dateTime().nullable()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {trainingLogId, exerciseId, position};
}
