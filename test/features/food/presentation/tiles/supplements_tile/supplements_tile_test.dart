import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/food/di/day_supplement_repository_provider.dart';
import 'package:gym_force/features/food/domain/entities/day_supplement.dart';
import 'package:gym_force/features/food/domain/repositories/day_supplement_repository.dart';
import 'package:gym_force/features/food/presentation/tiles/supplements_tile/supplements_tile.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/supplements/supplement_color.dart';
import 'package:gym_force/shared/supplements/supplement_shape.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/test_app.dart';

/// Keeps one day's supplements in memory.
class _MemoryRepository implements DaySupplementRepository {
  _MemoryRepository(this.supplements);

  List<DaySupplement> supplements;
  final _changes = StreamController<List<DaySupplement>>.broadcast();

  @override
  Stream<List<DaySupplement>> watchDay(DateTime date) async* {
    yield supplements;
    yield* _changes.stream;
  }

  @override
  Future<Result<void>> setTaken(
    String supplementId,
    DateTime date, {
    required bool taken,
  }) async {
    supplements = [
      for (final s in supplements)
        s.id == supplementId ? s.copyWith(taken: taken) : s,
    ];
    _changes.add(supplements);
    return const Ok(null);
  }
}

DaySupplement _supplement(String id, SupplementColor color, {bool taken = false}) =>
    DaySupplement(
      id: id,
      name: 'Suplement $id',
      dose: '1 kapsułka',
      shape: SupplementShape.capsule,
      color: color,
      taken: taken,
    );

Future<_MemoryRepository> _pumpTile(WidgetTester tester) async {
  // The test font is wider than the app's, so "wzięte" needs room.
  tester.view
    ..physicalSize = const Size(500, 1000)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final repository = _MemoryRepository([
    _supplement('a', SupplementColor.orange, taken: true),
    _supplement('b', SupplementColor.teal),
    _supplement('c', SupplementColor.violet),
  ]);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        daySupplementRepositoryProvider.overrideWithValue(repository),
        todayProvider.overrideWithValue(DateTime(2026, 12, 16)),
      ],
      child: const TestApp(
        home: Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: SupplementsTile(),
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 1));
  return repository;
}

/// Lets the taps' bursts and jumps play out.
Future<void> _playOut(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  testWidgets('taking supplements bursts, and the last one ends the day', (
    tester,
  ) async {
    final repository = await _pumpTile(tester);
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Suplement b'));
    await _playOut(tester);
    expect(find.text('2'), findsOneWidget);

    // The day's last one.
    await tester.tap(find.text('Suplement c'));
    await _playOut(tester);
    expect(find.text('3'), findsOneWidget);
    expect(repository.supplements.every((s) => s.taken), isTrue);

    // Taking one back plays nothing.
    await tester.tap(find.text('Suplement a'));
    await _playOut(tester);
    expect(find.text('2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
