import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/dev/demo_frame.dart';
import 'package:material_ui/material_ui.dart';

const _app = Key('app');

/// Shows an app in the frame in a window of [window] and gives the screen
/// size the app sees. The app takes all of it.
Future<Size> _screenIn(WidgetTester tester, Size window) async {
  tester.view.physicalSize = window;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  late Size seen;
  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => DemoFrame(child: child!),
      home: Builder(
        builder: (context) {
          seen = MediaQuery.sizeOf(context);
          return const SizedBox.expand(key: _app);
        },
      ),
    ),
  );
  expect(tester.getSize(find.byKey(_app)), seen);
  return seen;
}

void main() {
  testWidgets('a phone gets the app on its whole screen', (tester) async {
    expect(await _screenIn(tester, const Size(390, 844)), const Size(390, 844));
    expect(find.text('Kod na GitHubie'), findsNothing);
  });

  testWidgets('a laptop gets the app in a phone, with the words beside', (
    tester,
  ) async {
    const window = Size(1440, 900);

    expect(
      await _screenIn(tester, window),
      Size(
        DemoFrame.phoneScreen.width,
        window.height - 2 * (DemoFrame.margin + DemoFrame.bezel),
      ),
    );
    expect(find.text('Kod na GitHubie'), findsOneWidget);
  });

  testWidgets('a narrower window gets the phone without the words', (
    tester,
  ) async {
    expect(
      await _screenIn(tester, const Size(800, 1000)),
      DemoFrame.phoneScreen,
    );
    expect(find.text('Kod na GitHubie'), findsNothing);
  });
}
