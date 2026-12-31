import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/dev/demo_frame.dart';
import 'package:gym_force/dev/demo_language.dart';
import 'package:gym_force/dev/demo_phone.dart';
import 'package:gym_force/shared/l10n/di/app_locale_provider.dart';
import 'package:gym_force/shared/l10n/di/language_choice_repository_provider.dart';
import 'package:gym_force/shared/l10n/di/phone_locales_provider.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../support/memory_language_choice_repository.dart';

const _app = Key('app');

/// What the app saw of its screen the last time it was built.
late MediaQueryData _seen;

/// How many times the app was created.
var _created = 0;

/// The language the app was shown in the last time it was built.
late String _seenLanguage;

/// Shows an app in the frame in a window of [window], wired to its
/// language as the real app is. The browser's languages are [browser].
Future<void> _pumpIn(
  WidgetTester tester,
  Size window, {
  List<Locale> browser = const [Locale('pl')],
}) async {
  tester.view.physicalSize = window;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        languageChoiceRepositoryProvider.overrideWithValue(
          MemoryLanguageChoiceRepository(),
        ),
        phoneLocalesProvider.overrideWithValue(browser),
      ],
      child: Consumer(
        builder: (context, ref, _) => MaterialApp(
          locale: ref.watch(appLocaleProvider),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          builder: (context, child) => DemoFrame(child: child!),
          home: const _App(),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUp(() => _created = 0);

  testWidgets('a phone gets the app on its whole screen', (tester) async {
    await _pumpIn(tester, const Size(390, 844));

    expect(_seen.size, const Size(390, 844));
    expect(_seen.padding, EdgeInsets.zero);
    expect(find.text('Kod na GitHubie'), findsNothing);
  });

  testWidgets('a laptop gets the app on the first phone, with the words '
      'and the phones beside', (tester) async {
    await _pumpIn(tester, const Size(1440, 1000));
    const phone = DemoFrame.firstPhone;

    expect(_seen.size, phone.screen);
    expect(_seen.padding, phone.safeArea);
    expect(tester.getRect(find.byKey(_app)).size, phone.screen);
    expect(find.text('Kod na GitHubie'), findsOneWidget);
    for (final option in DemoPhone.values) {
      expect(find.text(option.label), findsOneWidget);
    }
  });

  testWidgets('screen readers reach the phones and the link beside the app, '
      'which is on a route', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pumpIn(tester, const Size(1440, 1000));

    for (final option in DemoPhone.values) {
      expect(find.bySemanticsLabel(option.label), findsOneWidget);
    }
    expect(find.bySemanticsLabel('Kod na GitHubie'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('choosing another phone gives the app its screen and keeps '
      'the app as it was', (tester) async {
    await _pumpIn(tester, const Size(1440, 1000));

    await tester.tap(find.text(DemoPhone.pixel8.label));
    await tester.pump();

    expect(_seen.size, DemoPhone.pixel8.screen);
    expect(_seen.padding, DemoPhone.pixel8.safeArea);
    expect(_created, 1);
  });

  testWidgets('the phones stay where they are when another is chosen', (
    tester,
  ) async {
    await _pumpIn(tester, const Size(1440, 1000));
    Offset place(DemoPhone option) =>
        tester.getTopLeft(find.text(option.label));
    final before = {
      for (final option in DemoPhone.values) option: place(option),
    };

    for (final chosen in DemoPhone.values) {
      await tester.tap(find.text(chosen.label));
      await tester.pumpAndSettle();
      for (final option in DemoPhone.values) {
        expect(place(option), before[option], reason: 'with ${chosen.label}');
      }
    }
  });

  testWidgets('the panel offers every language under its own name and '
      'shows the one in use', (tester) async {
    await _pumpIn(tester, const Size(1440, 1000));

    for (final name in [
      'Deutsch',
      'English',
      'Español',
      'Français',
      'Polski',
      'Português',
      'हिन्दी',
    ]) {
      expect(find.text(name), findsOneWidget);
    }
    expect(find.text('Język'), findsOneWidget);
    expect(_seenLanguage, 'pl');
  });

  testWidgets('choosing a language turns the panel and the app to it and '
      'keeps the app as it was', (tester) async {
    await _pumpIn(tester, const Size(1440, 1000));

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Code on GitHub'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(_seenLanguage, 'en');
    expect(_created, 1);
  });

  testWidgets("the demo starts in the browser's language, and in English "
      'when the app does not have it', (tester) async {
    await _pumpIn(
      tester,
      const Size(1440, 1000),
      browser: const [Locale('de', 'AT')],
    );
    expect(find.text('Code auf GitHub'), findsOneWidget);
    expect(_seenLanguage, 'de');

    await tester.pumpWidget(const SizedBox());
    await _pumpIn(
      tester,
      const Size(1440, 1000),
      browser: const [Locale('ja'), Locale('sv')],
    );
    expect(find.text('Code on GitHub'), findsOneWidget);
    expect(_seenLanguage, 'en');
  });

  testWidgets('the panel fits a window too low for it', (tester) async {
    await _pumpIn(tester, const Size(1440, 600));

    expect(tester.takeException(), isNull);
    expect(find.text('Kod na GitHubie'), findsOneWidget);
  });

  test('a link names the language of the demo with lang', () {
    LanguageChoice? of(String address) => demoLanguageOf(Uri.parse(address));
    const demo = 'https://example.github.io/gym_force/';

    expect(of('$demo?lang=en#/'), LanguageChoice.english);
    expect(of('$demo?lang=DE'), LanguageChoice.german);
    expect(of('$demo?lang=pt-BR'), LanguageChoice.portuguese);
    expect(of('$demo?wasm=0&lang=hi'), LanguageChoice.hindi);
    // Not a language of the app, or none named: the browser's counts.
    expect(of('$demo?lang=ja'), isNull);
    expect(of('$demo?lang='), isNull);
    expect(of(demo), isNull);
  });

  testWidgets('a low window makes the whole phone smaller', (tester) async {
    const window = Size(1280, 720);
    await _pumpIn(tester, window);
    const phone = DemoFrame.firstPhone;
    final scale = (window.height - 2 * DemoFrame.margin) / phone.body.height;

    // The app still lays out as on the phone.
    expect(_seen.size, phone.screen);
    final shown = tester.getRect(find.byKey(_app)).size;
    expect(shown.width, moreOrLessEquals(phone.screen.width * scale));
    expect(shown.height, moreOrLessEquals(phone.screen.height * scale));
  });

  testWidgets('a narrower window gets the phone without the words', (
    tester,
  ) async {
    await _pumpIn(tester, const Size(800, 1000));

    expect(_seen.size, DemoFrame.firstPhone.screen);
    expect(find.text('Kod na GitHubie'), findsNothing);
    expect(find.text(DemoPhone.pixel8.label), findsNothing);
  });
}

/// Stands in for the app: notes what it sees of its screen and how many
/// times it was created.
class _App extends StatefulWidget {
  const _App();

  @override
  State<_App> createState() => _AppState();
}

class _AppState extends State<_App> {
  @override
  void initState() {
    super.initState();
    _created++;
  }

  @override
  Widget build(BuildContext context) {
    _seen = MediaQuery.of(context);
    _seenLanguage = Localizations.localeOf(context).languageCode;
    return const SizedBox.expand(key: _app);
  }
}
