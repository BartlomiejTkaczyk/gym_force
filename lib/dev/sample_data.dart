import 'package:drift/drift.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Stores sample data where nothing is stored yet; existing data stays as it
/// is. The app has no way to enter this data yet.
Future<void> writeSampleData(AppDatabase database) async {
  await database
      .into(database.userProfiles)
      .insert(
        UserProfilesCompanion.insert(
          firstName: 'Bartłomiej',
          lastName: 'Tkaczyk',
        ),
        // The profile has one row; an existing one wins.
        mode: InsertMode.insertOrIgnore,
      );
}
