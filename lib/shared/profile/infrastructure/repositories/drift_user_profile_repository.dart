import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';
import 'package:health_force_mockup/shared/profile/domain/entities/user_profile.dart';
import 'package:health_force_mockup/shared/profile/domain/repositories/user_profile_repository.dart';
import 'package:health_force_mockup/shared/profile/infrastructure/mappers/user_profile_row_mapper.dart';

/// Keeps the profile in the local database.
class DriftUserProfileRepository implements UserProfileRepository {
  const DriftUserProfileRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<UserProfile?> watch() => _database
      .select(_database.userProfiles)
      .watchSingleOrNull()
      .map((row) => row?.toDomain())
      .mapDriftErrors();

  @override
  Future<Result<void>> changeStartDate(DateTime date) => runDrift(() async {
    await _database
        .update(_database.userProfiles)
        .write(
          UserProfilesCompanion(
            startDate: Value(date),
            updatedAt: Value(DateTime.now()),
          ),
        );
  });
}
