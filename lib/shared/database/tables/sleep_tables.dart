import 'package:drift/drift.dart';

/// The sleep settings. Holds one row at most; until the first change there is
/// none.
@DataClassName('SleepSettingsRow')
class SleepSettings extends Table {
  /// Always 1: the app has one set of sleep settings.
  IntColumn get id => integer().withDefault(const Constant(1))();

  /// How long the user wants to sleep.
  IntColumn get goalMinutes => integer()();

  /// How long falling asleep usually takes.
  IntColumn get fallAsleepMinutes => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}

/// The user's nights, from "Idę spać" to "Wstaję", or typed in by hand. A
/// night belongs to the day the user woke up, or to the next one when woken
/// up from 14:00 on.
@DataClassName('NightRow')
class Nights extends Table {
  /// A UUID made in the app.
  TextColumn get id => text()();

  /// When "Idę spać" was pressed; for a night typed in whole, when the user
  /// fell asleep.
  DateTimeColumn get markedAt => dateTime()();

  /// When the user fell asleep, typed in by hand or moved by "−10" and
  /// "+10"; null while it is counted from [markedAt].
  DateTimeColumn get typedAsleepAt => dateTime().nullable()();

  /// When "Wstaję" was pressed, or the time typed in; null while the night
  /// goes on.
  DateTimeColumn get wokeAt => dateTime().nullable()();

  /// The name of how the night felt, e.g. `good`; null until the user says.
  TextColumn get rating => text().nullable()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
