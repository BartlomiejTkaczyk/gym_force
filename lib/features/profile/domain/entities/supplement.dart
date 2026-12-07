import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/features/profile/domain/enums/supplement_color.dart';
import 'package:health_force_mockup/features/profile/domain/enums/supplement_shape.dart';

part 'supplement.freezed.dart';

/// A supplement the user takes every day.
@freezed
abstract class Supplement with _$Supplement {
  const factory Supplement({
    required String id,
    required String name,

    /// As the user wrote it, e.g. "5 g" or "1 kapsułka".
    required String dose,
    required SupplementShape shape,
    required SupplementColor color,

    /// The time of the daily reminder; null without one.
    int? reminderMinuteOfDay,
  }) = _Supplement;

  const Supplement._();

  /// The time a new reminder starts with: 08:00.
  static const newReminderMinuteOfDay = 8 * 60;

  /// A supplement with nothing filled in yet: a capsule in a colour none of
  /// the [others] has. Once every colour is taken, the colours repeat.
  static Supplement blank({
    required String id,
    required List<Supplement> others,
  }) {
    final taken = {for (final other in others) other.color};
    final free = SupplementColor.values.where(
      (color) => !taken.contains(color),
    );

    return Supplement(
      id: id,
      name: '',
      dose: '',
      shape: SupplementShape.capsule,
      color:
          free.firstOrNull ??
          SupplementColor.values[others.length % SupplementColor.values.length],
    );
  }
}
