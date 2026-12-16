import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/food/di/day_nutrition_repository_provider.dart';
import 'package:gym_force/features/food/domain/entities/day_nutrition.dart';
import 'package:gym_force/features/food/domain/entities/nutrition_amounts.dart';
import 'package:gym_force/features/food/domain/repositories/day_nutrition_repository.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/nutrition_tile.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:material_ui/material_ui.dart';

/// Keeps one day in memory.
class _MemoryRepository implements DayNutritionRepository {
  _MemoryRepository(this.day);

  DayNutrition day;
  final _changes = StreamController<DayNutrition>.broadcast();

  @override
  Stream<DayNutrition> watchDay(DateTime date) async* {
    yield day;
    yield* _changes.stream;
  }

  @override
  Future<Result<void>> setEaten(DateTime date, NutritionAmounts eaten) async {
    day = day.copyWith(eaten: eaten);
    _changes.add(day);
    return const Ok(null);
  }
}

const _goal = DayNutrition.initialGoal;

const _halfway = NutritionAmounts(
  caloriesKcal: 1100,
  proteinGrams: 70,
  carbsGrams: 125,
  fatGrams: 35,
);

Future<_MemoryRepository> _pumpTile(WidgetTester tester, NutritionAmounts eaten) async {
  // The test font is wider than the app's, so the big calories need room.
  tester.view
    ..physicalSize = const Size(430, 1400)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final repository = _MemoryRepository(DayNutrition(eaten: eaten, goal: _goal));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dayNutritionRepositoryProvider.overrideWithValue(repository),
        todayProvider.overrideWithValue(DateTime(2026, 12, 15)),
      ],
      child: const MaterialApp(
        locale: Locale('pl'),
        supportedLocales: [Locale('pl')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: NutritionTile(),
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 1));
  return repository;
}

FilledButton _metButton(WidgetTester tester) => tester.widget<FilledButton>(
  find.ancestor(
    of: find.text('Warunki spełnione'),
    matching: find.byWidgetPredicate((widget) => widget is FilledButton),
  ),
);

void main() {
  testWidgets('"Warunki spełnione" sets everything to its goal, "Cofnij" takes it back', (
    tester,
  ) async {
    final repository = await _pumpTile(tester, _halfway);

    await tester.tap(find.text('Warunki spełnione'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(repository.day.eaten, _goal);
    expect(find.text('2200'), findsOneWidget);
    expect(find.text('Kalorie i makro ustawione na cel.'), findsOneWidget);
    expect(_metButton(tester).enabled, isFalse);

    await tester.tap(find.text('Cofnij'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(repository.day.eaten, _halfway);
    expect(find.text('1100'), findsOneWidget);
    expect(_metButton(tester).enabled, isTrue);
  });

  testWidgets('with everything at its goal "Warunki spełnione" waits', (tester) async {
    await _pumpTile(tester, _goal);
    expect(_metButton(tester).enabled, isFalse);
  });
}
