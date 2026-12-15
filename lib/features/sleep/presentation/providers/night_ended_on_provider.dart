import 'package:gym_force/features/sleep/di/night_repository_provider.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'night_ended_on_provider.g.dart';

/// The night that belongs to [date] ([Night.dayOf]), the one that counts for
/// that day.
@riverpod
Stream<Night?> nightEndedOn(Ref ref, DateTime date) =>
    ref.watch(nightRepositoryProvider).watchEndedOn(date);
