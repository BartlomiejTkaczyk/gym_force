import 'dart:typed_data';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/progress_photo.dart';

/// The body photos.
abstract interface class ProgressPhotoRepository {
  /// Every photo without its picture, oldest day first and in the order
  /// they were added on a day; now and after every change.
  Stream<List<ProgressPhoto>> watchPhotos();

  /// Adds [images] as photos of [date], after those the day has.
  Future<Result<void>> addPhotos(DateTime date, List<Uint8List> images);

  /// Removes the photo [photoId] for good.
  Future<Result<void>> removePhoto(String photoId);

  /// The picture of the photo [photoId]; null when there is none.
  Future<Result<Uint8List?>> readImage(String photoId);
}
