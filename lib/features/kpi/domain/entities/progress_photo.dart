import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress_photo.freezed.dart';

/// A body photo, without its picture: that is read when it is shown.
@freezed
abstract class ProgressPhoto with _$ProgressPhoto {
  const factory ProgressPhoto({required String id, required DateTime date}) =
      _ProgressPhoto;
}
