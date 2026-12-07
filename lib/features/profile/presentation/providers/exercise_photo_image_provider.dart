import 'dart:typed_data';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/profile/di/training_plan_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'exercise_photo_image_provider.g.dart';

/// The picture of the photo [photoId]; null when there is none.
///
/// A photo's picture never changes (a swapped photo gets a new id), so it is
/// read once while shown.
@riverpod
Future<Uint8List?> exercisePhotoImage(Ref ref, String photoId) async =>
    switch (await ref
        .watch(trainingPlanRepositoryProvider)
        .readPhotoImage(photoId)) {
      Ok(:final value) => value,
      Err(:final error) => throw error,
    };
