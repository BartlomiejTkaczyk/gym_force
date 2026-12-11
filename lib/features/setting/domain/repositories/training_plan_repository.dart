import 'dart:typed_data';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_plan.dart';

/// Access to the training plans A and B.
abstract interface class TrainingPlanRepository {
  /// The plan [id], now and after every change; [TrainingPlan.empty] until
  /// something is set in it. The pictures of the photos are not read here.
  Stream<TrainingPlan> watch(TrainingPlanId id);

  /// Stores [plan] as it is: its exercises and their photos in their order.
  /// An exercise or a photo no longer in the plan is removed.
  ///
  /// [newImages] holds the pictures of the photos just added, by photo id;
  /// a new photo is stored only with its picture.
  Future<Result<void>> save(
    TrainingPlan plan, {
    Map<String, Uint8List> newImages = const {},
  });

  /// Stores each of [plans] as [save] does, all of them or, when one fails,
  /// none.
  Future<Result<void>> saveAll(
    List<TrainingPlan> plans, {
    Map<String, Uint8List> newImages = const {},
  });

  /// The picture of the photo [photoId]; null when there is no such
  /// photo.
  Future<Result<Uint8List?>> readPhotoImage(String photoId);
}
