import 'package:drift/drift.dart';

/// The profile of the app's user. Holds one row at most.
@DataClassName('UserProfileRow')
class UserProfiles extends Table {
  /// Always 1: the app has one user.
  IntColumn get id => integer().withDefault(const Constant(1))();

  TextColumn get firstName => text()();

  TextColumn get lastName => text()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}
