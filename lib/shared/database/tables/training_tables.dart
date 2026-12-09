import 'package:drift/drift.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';

/// The training plan of each week that was set. A week without a row follows
/// the latest week set before it.
@DataClassName('TrainingWeekRow')
class TrainingWeeks extends Table {
  /// The Monday the week starts on.
  TextColumn get weekStartDate => text().map(const CalendarDateConverter())();

  /// How many trainings the week has, with or without a day.
  IntColumn get trainingCount => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {weekStartDate};
}

/// The days of a week with a training, each with its own start time.
@DataClassName('TrainingDayRow')
class TrainingDays extends Table {
  TextColumn get weekStartDate => text()
      .references(TrainingWeeks, #weekStartDate, onDelete: KeyAction.cascade)
      .map(const CalendarDateConverter())();

  /// [DateTime.monday] (1) to [DateTime.sunday] (7).
  IntColumn get weekday => integer()();

  IntColumn get startMinuteOfDay => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {weekStartDate, weekday};
}

/// What became of the trainings, one row per day whose training is going
/// on, done or missed. A training day without a row has its training still
/// ahead.
@DataClassName('TrainingRow')
class Trainings extends Table {
  /// The day of the training.
  TextColumn get trainingDate => text().map(const CalendarDateConverter())();

  /// The name of what it is set to: `active` while it is going on, `done`
  /// or `missed`.
  TextColumn get status => text()();

  /// When it was started; null for one set done or missed without a start.
  DateTimeColumn get startedAt => dateTime().nullable()();

  /// When it was ended or set done.
  DateTimeColumn get finishedAt => dateTime().nullable()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {trainingDate};
}
