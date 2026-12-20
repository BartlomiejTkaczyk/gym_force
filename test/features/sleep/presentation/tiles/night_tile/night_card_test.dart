import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/features/sleep/domain/enums/sleep_rating.dart';
import 'package:gym_force/features/sleep/presentation/states/night_state.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_card.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_view.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/test_app.dart';

const _targets = SleepTargets.initial; // 8 h of sleep, 15 min to fall asleep

/// What the card was asked to do.
final _calls = <String>[];

Future<void> _pumpCard(
  WidgetTester tester,
  NightState nights,
  DateTime now, {
  Locale locale = const Locale('pl'),
}) async {
  // A small phone.
  tester.view
    ..physicalSize = const Size(360, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  _calls.clear();
  await tester.pumpWidget(
    TestApp(
      locale: locale,
      home: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: NightCard(
            view: NightView.of(nights, _targets, now),
            targets: _targets,
            now: now,
            onSleep: () => _calls.add('sleep'),
            onWake: () => _calls.add('wake'),
            onSooner: () => _calls.add('sooner'),
            onLater: () => _calls.add('later'),
            onEdit: (field) => _calls.add('edit ${field.name}'),
            onRate: (rating) => _calls.add('rate ${rating?.name}'),
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  final evening = DateTime(2026, 12, 14, 22, 30);

  testWidgets('before the night it offers "Idę spać" alone', (tester) async {
    await _pumpCard(tester, const NightState(), evening);
    expect(find.text('Noc pon. → wt.'), findsOneWidget);
    expect(find.text('pobudka 15 grudnia'), findsOneWidget);
    expect(find.text('Idąc spać teraz, wyśpisz się do 06:45.'), findsOneWidget);

    await tester.tap(find.text('Idę spać'));
    expect(_calls, ['sleep']);
  });

  testWidgets('after "Idę spać" it counts down to falling asleep', (
    tester,
  ) async {
    final night = Night(id: 'n', markedAt: evening);
    await _pumpCard(
      tester,
      NightState(current: night),
      evening.add(const Duration(seconds: 3)),
    );
    expect(find.text('zaśniesz za 14:57'), findsOneWidget);
    expect(find.text('Czas snu zacznie się liczyć o 22:45.'), findsOneWidget);
    expect(find.text('planowana'), findsOneWidget);

    await tester.tap(find.text('−10'));
    await tester.tap(find.text('+10'));
    await tester.tap(find.text('22:45'));
    expect(_calls, ['sooner', 'later', 'edit asleep']);
  });

  testWidgets('asleep, it counts the sleep', (tester) async {
    final night = Night(id: 'n', markedAt: evening);
    await _pumpCard(
      tester,
      NightState(current: night),
      DateTime(2026, 12, 15, 2, 45),
    );
    expect(find.text('Tyle już śpisz.'), findsOneWidget);

    await tester.tap(find.text('Wstaję'));
    expect(_calls, ['wake']);
  });

  testWidgets('once ended, it asks how the night felt', (tester) async {
    final night = Night(
      id: 'n',
      markedAt: evening,
      wokeAt: DateTime(2026, 12, 15, 6, 50),
      rating: SleepRating.good,
    );
    await _pumpCard(tester, NightState.of([night]), DateTime(2026, 12, 15, 9));
    expect(find.text('Jak się spało?'), findsOneWidget);
    expect(find.text('06:50'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Dobrze'));
    await tester.tap(find.bySemanticsLabel('Źle'));
    await tester.tap(find.text('06:50'));
    // "Idę spać" waits until the night is taken back with "Wstaję".
    await tester.tap(find.text('Idę spać'), warnIfMissed: false);
    expect(_calls, ['rate null', 'rate bad', 'edit ${NightField.woke.name}']);
  });

  testWidgets('speaks the language of the app', (tester) async {
    final night = Night(id: 'n', markedAt: evening);
    await _pumpCard(
      tester,
      NightState(current: night),
      evening.add(const Duration(seconds: 3)),
      locale: const Locale('en'),
    );

    expect(find.text('Night Mon → Tue'), findsOneWidget);
    expect(find.text('wake-up on December 15'), findsOneWidget);
    expect(find.text('goal: 8 h of sleep'), findsOneWidget);
    expect(find.text('asleep in 14:57'), findsOneWidget);
    expect(
      find.text('Sleep time starts counting at 10:45 PM.'),
      findsOneWidget,
    );
    expect(find.text('Going to sleep'), findsOneWidget);
    expect(find.text('Getting up'), findsOneWidget);
  });
}
