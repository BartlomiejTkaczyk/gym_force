import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/setting/presentation/screens/profile_screen.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:gym_force/shared/l10n/di/language_choice_repository_provider.dart';
import 'package:gym_force/shared/l10n/di/phone_locales_provider.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../support/memory_language_choice_repository.dart';
import '../../../../support/test_app.dart';

void main() {
  late int turnedOn;

  Future<void> pumpProfile(
    WidgetTester tester, {
    bool developerMode = false,
  }) async {
    turnedOn = 0;
    final database = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    addTearDown(database.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          languageChoiceRepositoryProvider.overrideWithValue(
            MemoryLanguageChoiceRepository(),
          ),
          phoneLocalesProvider.overrideWithValue(const [Locale('pl')]),
        ],
        child: TestApp(
          home: ProfileScreen(
            onSleepSettingsOpened: () {},
            onFoodSettingsOpened: () {},
            onTrainingSettingsOpened: () {},
            onKpiSettingsOpened: () {},
            onPlanOpened: (_) {},
            onAccountOpened: () {},
            onBack: () {},
            onDeveloperModeTurnedOn: developerMode ? null : () => turnedOn++,
            onDeveloperOpened: developerMode ? () {} : null,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> tapTitle(WidgetTester tester, int times) async {
    for (var i = 0; i < times; i++) {
      await tester.tap(find.text('Profil'));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  const question = 'Czy chcesz uruchomić tryb deweloperski?';

  testWidgets('five quick taps on the title ask about developer mode, and '
      '"Uruchom" turns it on', (tester) async {
    await pumpProfile(tester);

    await tapTitle(tester, 4);
    expect(find.text(question), findsNothing);
    await tapTitle(tester, 1);
    expect(find.text(question), findsOneWidget);

    await tester.tap(find.text('Uruchom'));
    await tester.pump();
    expect(turnedOn, 1);
  });

  testWidgets('"Anuluj" leaves developer mode off', (tester) async {
    await pumpProfile(tester);

    await tapTitle(tester, 5);
    await tester.tap(find.text('Anuluj'));
    await tester.pump();

    expect(turnedOn, 0);
  });

  testWidgets('slow taps ask nothing', (tester) async {
    await pumpProfile(tester);

    for (var i = 0; i < 5; i++) {
      await tester.tap(find.text('Profil'));
      await tester.pump(const Duration(seconds: 1));
    }

    expect(find.text(question), findsNothing);
  });

  testWidgets('without developer mode, has no "Deweloper"', (tester) async {
    await pumpProfile(tester);
    await tester.drag(find.byType(Scrollable), const Offset(0, -2000));
    await tester.pump();

    expect(find.text('Deweloper'), findsNothing);
  });

  testWidgets('in developer mode, shows "Deweloper"', (tester) async {
    await pumpProfile(tester, developerMode: true);
    await tester.scrollUntilVisible(find.text('Deweloper'), 200);

    expect(find.text('Deweloper'), findsOneWidget);
  });
}
