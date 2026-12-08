import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/presentation/view_models/night_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recent_nights_provider.g.dart';

/// The nights of "Ostatnie 7 nocy", oldest first: the six before last
/// night, then last night.
///
/// The six earlier nights are fake until nights are stored.
@riverpod
List<Night> recentNights(Ref ref) {
  final today = ref.watch(todayProvider);
  final last = ref.watch(nightViewModelProvider).last;
  return [
    for (final (daysAgo, asleep, woke) in _fakeNights)
      _fakeNight(today.subtract(Duration(days: daysAgo)), asleep, woke),
    ?last,
  ];
}

/// Days before today, falling asleep and waking up as minutes from the
/// morning's midnight: -10 is 23:50 the evening before.
const _fakeNights = [
  (6, -10, 7 * 60 + 20),
  (5, 10, 8 * 60 + 25),
  (4, -25, 6 * 60 + 45),
  (3, 40, 6 * 60 + 50),
  (2, -40, 7 * 60),
  (1, -15, 6 * 60 + 55),
];

Night _fakeNight(DateTime morning, int asleep, int woke) {
  final asleepAt = morning.add(Duration(minutes: asleep));
  return Night(
    markedAt: asleepAt,
    typedAsleepAt: asleepAt,
    wokeAt: morning.add(Duration(minutes: woke)),
  );
}
