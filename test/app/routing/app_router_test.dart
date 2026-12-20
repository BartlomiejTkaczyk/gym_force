import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_force/app/gym_force_app.dart';
import 'package:gym_force/app/routing/app_router.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/home/presentation/screens/home_screen.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:gym_force/shared/day_areas/day_areas_provider.dart';
import 'package:gym_force/shared/l10n/di/app_locale_provider.dart';
import 'package:gym_force/shared/profile/di/user_profile_repository_provider.dart';
import 'package:gym_force/shared/profile/domain/entities/user_profile.dart';
import 'package:gym_force/shared/profile/domain/repositories/user_profile_repository.dart';
import 'package:material_ui/material_ui.dart';

/// A user who has no profile yet.
class _NoProfileRepository implements UserProfileRepository {
  @override
  Stream<UserProfile?> watch() => Stream.value(null);

  @override
  Future<Result<void>> changeStartDate(DateTime date) async => const Ok(null);
}

final _sleepStatusProvider = FutureProvider<DayAreaStatus>(
  (ref) async => DayAreaStatus.todo,
);

final _sleepArea = DayArea(
  id: 'sleep',
  name: (_) => 'Sen',
  icon: Icons.bedtime_outlined,
  statusProvider: (date) => _sleepStatusProvider,
);

void main() {
  late GoRouter router;

  Future<void> pumpApp(WidgetTester tester) async {
    // A Pebble moves for as long as it is on screen. With reduced motion it
    // stands still, so the frames come to an end.
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final container = ProviderContainer.test(
      overrides: [
        dayAreasProvider.overrideWithValue([_sleepArea]),
        appLocaleProvider.overrideWithValue(const Locale('pl')),
        // The real one opens the database file.
        userProfileRepositoryProvider.overrideWithValue(_NoProfileRepository()),
        // The real one keeps a timer running until midnight.
        todayProvider.overrideWithValue(DateTime(2026, 12, 16)),
      ],
    );
    router = container.read(appRouterProvider);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const GymForceApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  String currentPath() => router.routerDelegate.currentConfiguration.uri.path;

  HomeScreen homeScreen(WidgetTester tester) =>
      tester.widget<HomeScreen>(find.byType(HomeScreen));

  testWidgets('starts on Home with no Area in the path', (tester) async {
    await pumpApp(tester);

    expect(currentPath(), '/home');
    expect(homeScreen(tester).selectedAreaId, isNull);
  });

  testWidgets('redirects the root path to Home', (tester) async {
    await pumpApp(tester);

    router.go('/');
    await tester.pumpAndSettle();

    expect(currentPath(), '/home');
  });

  testWidgets('selecting an Area changes the path but keeps the screen', (
    tester,
  ) async {
    await pumpApp(tester);
    final screenElement = tester.element(find.byType(HomeScreen));

    homeScreen(tester).onAreaSelected('sleep');
    await tester.pumpAndSettle();

    expect(currentPath(), '/home/sleep');
    expect(homeScreen(tester).selectedAreaId, 'sleep');
    expect(tester.element(find.byType(HomeScreen)), same(screenElement));
  });

  testWidgets('opens an Area from its path', (tester) async {
    await pumpApp(tester);

    router.go('/home/sleep');
    await tester.pumpAndSettle();

    expect(homeScreen(tester).selectedAreaId, 'sleep');
  });

  testWidgets('falls back to Home for an unknown Area', (tester) async {
    await pumpApp(tester);

    router.go('/home/unknown');
    await tester.pumpAndSettle();

    expect(currentPath(), '/home');
    expect(homeScreen(tester).selectedAreaId, isNull);
  });
}
