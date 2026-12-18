import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/dev/demo_frame.dart';
import 'package:gym_force/dev/demo_phone.dart';
import 'package:material_ui/material_ui.dart';

const _app = Key('app');

/// What the app saw of its screen the last time it was built.
late MediaQueryData _seen;

/// How many times the app was created.
var _created = 0;

/// Shows an app in the frame in a window of [window].
Future<void> _pumpIn(WidgetTester tester, Size window) async {
  tester.view.physicalSize = window;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => DemoFrame(child: child!),
      home: const _App(),
    ),
  );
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
    return const SizedBox.expand(key: _app);
  }
}
