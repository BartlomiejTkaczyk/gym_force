import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry_dialog.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/test_app.dart';

const _targets = SleepTargets.initial; // 8 h of sleep, 15 min to fall asleep

/// The night of Friday to Saturday, long over.
final _day = DateTime(2026, 12, 12);

/// What the dialog completed with; the list is empty while it is open.
final _saved = <NightDraft?>[];

Future<void> _openDialog(WidgetTester tester, {Night? night}) async {
  _saved.clear();
  final entry = NightEntry(day: _day, current: false, targets: _targets, night: night);
  await tester.pumpWidget(
    TestApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async => _saved.add(await showNightEntryDialog(context, entry: entry)),
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('names the night and says how long it comes to', (tester) async {
    await _openDialog(tester);

    expect(find.text('Noc pt. → sob.'), findsOneWidget);
    expect(find.text('pobudka 12 grudnia'), findsOneWidget);
    expect(find.text('Zaśnięcie'), findsOneWidget);
    expect(find.text('Pobudka'), findsOneWidget);
    expect(find.text('Razem 8 h, 100% celu.'), findsOneWidget);

    await tester.tap(find.text('Zapisz'));
    await tester.pumpAndSettle();

    expect(_saved, hasLength(1));
    expect(_saved.single?.asleep, 23 * 60);
    expect(_saved.single?.woke, 7 * 60);
  });

  testWidgets('says why the times cannot be saved, and waits', (tester) async {
    // From 12:15 to 06:00: longer than a night can be.
    final night = Night(
      id: 'n',
      markedAt: DateTime(2026, 12, 11, 12),
      wokeAt: DateTime(2026, 12, 12, 6),
    );
    await _openDialog(tester, night: night);

    expect(find.text('Wychodzi ponad 16 h snu. Sprawdź obie godziny.'), findsOneWidget);

    await tester.tap(find.text('Zapisz'));
    await tester.pumpAndSettle();

    expect(_saved, isEmpty);

    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();

    expect(_saved, [null]);
  });
}
