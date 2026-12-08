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

/// The user's nights, from "Zaczynam sen" to "Wstaję". A night belongs to the
/// day the user woke up.
@DataClassName('NightRow')
class Nights extends Table {
  /// A UUID made in the app.
  TextColumn get id => text()();

  /// When "Zaczynam sen" was pressed.
  DateTimeColumn get markedAt => dateTime()();

  /// When the user fell asleep, typed in by hand; null while it is counted
  /// from [markedAt].
  DateTimeColumn get typedAsleepAt => dateTime().nullable()();

  /// When "Wstaję" was pressed; null while the night goes on.
  DateTimeColumn get wokeAt => dateTime().nullable()();

  /// The name of how the night felt, e.g. `good`; null until the user says.
  TextColumn get rating => text().nullable()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
