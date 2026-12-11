import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/domain/enums/sleep_rating.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Turns a stored night into the domain model.
extension NightRowMapper on NightRow {
  Night toDomain() => Night(
    id: id,
    markedAt: markedAt,
    typedAsleepAt: typedAsleepAt,
    wokeAt: wokeAt,
    rating: switch (rating) {
      final name? => SleepRating.values.byName(name),
      null => null,
    },
  );
}

/// Turns the domain model into what is stored.
extension NightToRow on Night {
  NightsCompanion toRow({required DateTime updatedAt}) => NightsCompanion.insert(
    id: id,
    markedAt: markedAt,
    typedAsleepAt: Value(typedAsleepAt),
    wokeAt: Value(wokeAt),
    rating: Value(rating?.name),
    updatedAt: Value(updatedAt),
  );
}
