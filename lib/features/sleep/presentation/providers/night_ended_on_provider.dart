import 'package:health_force_mockup/features/sleep/di/night_repository_provider.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'night_ended_on_provider.g.dart';

/// The night that ended on [date], the one that counts for that day.
@riverpod
Stream<Night?> nightEndedOn(Ref ref, DateTime date) =>
    ref.watch(nightRepositoryProvider).watchEndedOn(date);
