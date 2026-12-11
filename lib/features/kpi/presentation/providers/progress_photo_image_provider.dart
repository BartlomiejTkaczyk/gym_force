import 'dart:typed_data';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/kpi/di/progress_photo_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'progress_photo_image_provider.g.dart';

/// The picture of the body photo [photoId]; null when there is none.
///
/// A photo's picture never changes, so it is read once while shown.
@riverpod
Future<Uint8List?> progressPhotoImage(Ref ref, String photoId) async =>
    switch (await ref
        .watch(progressPhotoRepositoryProvider)
        .readImage(photoId)) {
      Ok(:final value) => value,
      Err(:final error) => throw error,
    };
