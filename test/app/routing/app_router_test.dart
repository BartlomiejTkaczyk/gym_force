import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:health_force_mockup/app/health_force_app.dart';
import 'package:health_force_mockup/app/routing/app_router.dart';
import 'package:health_force_mockup/features/home/presentation/screens/home_screen.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:health_force_mockup/shared/day_areas/day_areas_provider.dart';
import 'package:material_ui/material_ui.dart';

final _sleepStatusProvider = FutureProvider<DayAreaStatus>(
  (ref) async => DayAreaStatus.todo,
);

final _sleepArea = DayArea(
  id: 'sleep',
  name: 'Sen',
  icon: Icons.bedtime_outlined,
  statusProvider: (date) => _sleepStatusProvider,
);

void main() {
  late GoRouter router;

  Future<void> pumpApp(WidgetTester tester) async {
    final container = ProviderContainer.test(
      overrides: [
        dayAreasProvider.overrideWithValue([_sleepArea]),
      ],
    );
    router = container.read(appRouterProvider);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const HealthForceApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  String currentPath() => router.routerDelegate.currentConfiguration.uri.path;

  HomeScreen homeScreen(WidgetTester tester) =>
      tester.widget<HomeScreen>(find.byType(HomeScreen));

  testWidgets('starts on Home with no Area selected', (tester) async {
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

    homeScreen(tester).onAreaSelected(null);
    await tester.pumpAndSettle();

    expect(currentPath(), '/home');
    expect(homeScreen(tester).selectedAreaId, isNull);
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
