import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/language_group.dart';
import 'package:gym_force/shared/l10n/di/app_locale_provider.dart';
import 'package:gym_force/shared/l10n/di/chosen_language_provider.dart';
import 'package:gym_force/shared/l10n/di/language_choice_repository_provider.dart';
import 'package:gym_force/shared/l10n/di/phone_locales_provider.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/memory_language_choice_repository.dart';
import '../../../../../support/test_app.dart';

void main() {
  late List<LanguageChoice> chosen;

  Future<void> pumpGroup(WidgetTester tester, LanguageChoice choice) async {
    chosen = [];
    await tester.pumpWidget(
      TestApp(
        home: Scaffold(
          body: LanguageGroup(choice: choice, onChosen: chosen.add),
        ),
      ),
    );
  }

  testWidgets('lists the languages by their own names and ticks the current '
      'choice', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpGroup(tester, LanguageChoice.polish);

    expect(find.text('Język'), findsOneWidget);
    expect(
      [
        for (final row in tester.widgetList<Text>(
          find.descendant(
            of: find.byType(GestureDetector),
            matching: find.byType(Text),
          ),
        ))
          row.data,
      ],
      [
        'Język systemu',
        'Deutsch',
        'English',
        'Español',
        'Français',
        'Polski',
        'Português',
        'हिन्दी',
      ],
    );
    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Polski')),
      isSemantics(isChecked: true, isInMutuallyExclusiveGroup: true),
    );
    expect(
      tester.getSemantics(find.text('English')),
      isSemantics(isChecked: false, hasTapAction: true),
    );
    semantics.dispose();
  });

  testWidgets('chooses another language on a tap', (tester) async {
    await pumpGroup(tester, LanguageChoice.system);

    await tester.tap(find.text('English'));

    expect(chosen, [LanguageChoice.english]);
  });

  testWidgets('does nothing for the current choice', (tester) async {
    await pumpGroup(tester, LanguageChoice.polish);

    await tester.tap(find.text('Polski'));

    expect(chosen, isEmpty);
  });

  testWidgets("switches the app's language at once", (tester) async {
    // Wired as on the Profile screen, in an app that follows the choice.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          languageChoiceRepositoryProvider.overrideWithValue(
            MemoryLanguageChoiceRepository(),
          ),
          phoneLocalesProvider.overrideWithValue(const [Locale('pl')]),
        ],
        child: Consumer(
          builder: (context, ref, _) => MaterialApp(
            locale: ref.watch(appLocaleProvider),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: Scaffold(
              body: Consumer(
                builder: (context, ref, _) => LanguageGroup(
                  choice: ref.watch(chosenLanguageProvider),
                  onChosen: (choice) =>
                      ref.read(chosenLanguageProvider.notifier).choose(choice),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Język'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Language'), findsOneWidget);
    expect(find.text('System language'), findsOneWidget);
    expect(
      find.descendant(
        of: find.ancestor(
          of: find.text('English'),
          matching: find.byType(GestureDetector),
        ),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('हिन्दी'));
    await tester.pumpAndSettle();

    expect(find.text('भाषा'), findsOneWidget);
    expect(find.text('सिस्टम की भाषा'), findsOneWidget);
  });
}
