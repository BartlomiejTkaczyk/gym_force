import 'dart:typed_data';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/kpi/di/progress_photo_repository_provider.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/progress_photo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'progress_photos_view_model.g.dart';

/// Every body photo without its picture, oldest day first, and the ways to
/// add and remove photos.
@riverpod
class ProgressPhotosViewModel extends _$ProgressPhotosViewModel {
  @override
  Stream<List<ProgressPhoto>> build() =>
      ref.watch(progressPhotoRepositoryProvider).watchPhotos();

  /// Adds [images] as photos of [date].
  Future<Result<void>> add(DateTime date, List<Uint8List> images) =>
      ref.read(progressPhotoRepositoryProvider).addPhotos(date, images);

  /// Removes the photo [photoId] for good.
  Future<Result<void>> remove(String photoId) =>
      ref.read(progressPhotoRepositoryProvider).removePhoto(photoId);
}
