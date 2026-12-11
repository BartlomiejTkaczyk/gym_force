import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/progress_photo.dart';
import 'package:health_force_mockup/features/kpi/domain/repositories/progress_photo_repository.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';
import 'package:health_force_mockup/shared/logging/image_fingerprint.dart';
import 'package:uuid/uuid.dart';

/// Keeps the body photos in the local database.
class DriftProgressPhotoRepository implements ProgressPhotoRepository {
  const DriftProgressPhotoRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<List<ProgressPhoto>> watchPhotos() {
    final photos = _database.progressPhotos;
    // Without the pictures: they are read one by one when shown.
    final query = _database.selectOnly(photos)
      ..addColumns([photos.id, photos.photoDate])
      ..orderBy([
        OrderingTerm.asc(photos.photoDate),
        OrderingTerm.asc(photos.position),
      ]);
    return query
        .watch()
        .map(
          (rows) => [
            for (final row in rows)
              ProgressPhoto(
                id: row.read(photos.id)!,
                date: const CalendarDateConverter().fromSql(
                  row.read(photos.photoDate)!,
                ),
              ),
          ],
        )
        .mapDriftErrors();
  }

  @override
  Future<Result<void>> addPhotos(DateTime date, List<Uint8List> images) =>
      runDrift(() async {
        final added = [
          for (final image in images) (id: const Uuid().v4(), image: image),
        ];

        await _database.transaction(() async {
          final photos = _database.progressPhotos;
          final last = photos.position.max();
          final row =
              await (_database.selectOnly(photos)
                    ..addColumns([last])
                    ..where(
                      photos.photoDate.equals(
                        const CalendarDateConverter().toSql(date),
                      ),
                    ))
                  .getSingle();
          final first = (row.read(last) ?? -1) + 1;
          final now = DateTime.now();

          await _database.batch((batch) {
            for (final (index, (:id, :image)) in added.indexed) {
              batch.insert(
                photos,
                ProgressPhotosCompanion.insert(
                  id: id,
                  photoDate: date,
                  position: first + index,
                  image: image,
                  updatedAt: Value(now),
                ),
              );
            }
          });
        });

        // The id and a fingerprint only: the picture stays out of the log.
        for (final (:id, :image) in added) {
          appLog.info('Body photo stored: $id, ${imageFingerprint(image)}');
        }
      });

  @override
  Future<Result<void>> removePhoto(String photoId) => runDrift(
    () => (_database.delete(
      _database.progressPhotos,
    )..where((row) => row.id.equals(photoId))).go(),
  );

  @override
  Future<Result<Uint8List?>> readImage(String photoId) => runDrift(() async {
    final photos = _database.progressPhotos;
    final row =
        await (_database.selectOnly(photos)
              ..addColumns([photos.image])
              ..where(photos.id.equals(photoId)))
            .getSingleOrNull();
    return row?.read(photos.image);
  });
}
