import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/ui/wheel/wheel.dart';
import 'package:gym_force/shared/ui/wheel/wheel_catch.dart';
import 'package:gym_force/shared/ui/wheel/wheel_row.dart';
import 'package:material_ui/material_ui.dart';

const _frame = Duration(milliseconds: 16);

/// A page of wheels, one row under another, so that wherever the page
/// stops, a wheel is under the finger.
class _Page {
  final scroll = ScrollController();
  final wheels = [
    for (var i = 0; i < 60; i++) FixedExtentScrollController(initialItem: 20),
  ];

  /// How many times "Zapisz", which lies over the page, was tapped.
  var saves = 0;

  Future<void> pump(WidgetTester tester, {bool covered = false}) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(scroll.dispose);
    for (final wheel in wheels) {
      addTearDown(wheel.dispose);
    }
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Stack(
            children: [
              SingleChildScrollView(
                controller: scroll,
                child: Column(
                  children: [
                    for (final wheel in wheels)
                      Padding(
                        padding: const EdgeInsets.only(right: 90),
                        child: WheelRow(
                          wheels: [
                            Wheel(
                              flex: 1,
                              controller: wheel,
                              values: [for (var i = 0; i < 41; i++) '$i'],
                              unit: 'kg',
                              unitWidth: 36,
                              label: 'Ciężar',
                              onChanged: (_) {},
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (covered)
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () => saves++,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Flings the page up and lets it slow down to [speed], in logical pixels
  /// a second.
  Future<void> flingAndSlowTo(WidgetTester tester, double speed) async {
    // From beside the wheels, or a wheel would take the fling.
    await tester.flingFrom(_besideWheel, const Offset(0, -200), 2000);
    // The page starts to move a frame after the finger is up.
    await tester.pump(_frame);
    var before = scroll.offset;
    await tester.pump(_frame);
    while ((scroll.offset - before) / 0.016 > speed) {
      before = scroll.offset;
      await tester.pump(_frame);
    }
    expect(scroll.position.isScrollingNotifier.value, isTrue);
  }

  bool get wheelTurned => wheels.any((wheel) => wheel.selectedItem != 20);

  /// The middle of the digits of a value now around the middle of the
  /// screen.
  Offset valueOnScreen(WidgetTester tester) => find
      .text('20')
      .evaluate()
      .map(
        (value) => tester.getCenter(find.byElementPredicate((e) => e == value)),
      )
      .firstWhere((center) => center.dy > 300 && center.dy < 500);
}

/// Over the values of the wheels.
const _onWheel = Offset(100, 400);

/// To the right of the wheels, where the page shows through.
const _besideWheel = Offset(350, 400);

Future<void> _drag(WidgetTester tester, Offset from) async {
  final finger = await tester.startGesture(from);
  for (var i = 0; i < 10; i++) {
    await finger.moveBy(const Offset(0, -8));
    await tester.pump(_frame);
  }
  await finger.up();
  await tester.pumpAndSettle();
}

void main() {
  final phones = TargetPlatformVariant({
    TargetPlatform.iOS,
    TargetPlatform.android,
  });

  testWidgets(
    'a finger on a wheel stops a page that creeps on and turns the wheel',
    (tester) async {
      final page = _Page();
      await page.pump(tester);
      await page.flingAndSlowTo(tester, 100);
      final stoppedAt = page.scroll.offset;

      await _drag(tester, _onWheel);

      expect(page.wheelTurned, isTrue);
      expect(page.scroll.offset, moreOrLessEquals(stoppedAt, epsilon: 1));
    },
    variant: phones,
  );

  testWidgets('a finger on the digits of a value is caught as well', (
    tester,
  ) async {
    final page = _Page();
    await page.pump(tester);
    await page.flingAndSlowTo(tester, 100);

    await _drag(tester, page.valueOnScreen(tester));

    expect(page.wheelTurned, isTrue);
  }, variant: phones);

  testWidgets('the wheel is caught just under the speed limit', (tester) async {
    final page = _Page();
    await page.pump(tester);
    await page.flingAndSlowTo(tester, WheelCatch.maxPageSpeed - 50);

    await _drag(tester, _onWheel);

    expect(page.wheelTurned, isTrue);
  }, variant: phones);

  testWidgets('a finger on a wheel drags a page that still moves fast', (
    tester,
  ) async {
    final page = _Page();
    await page.pump(tester);
    await page.flingAndSlowTo(tester, 1000);
    final stoppedAt = page.scroll.offset;

    await _drag(tester, _onWheel);

    expect(page.wheelTurned, isFalse);
    expect(page.scroll.offset, greaterThan(stoppedAt + 50));
  }, variant: phones);

  testWidgets('a finger beside the wheel drags the page', (tester) async {
    final page = _Page();
    await page.pump(tester);
    await page.flingAndSlowTo(tester, 100);
    final stoppedAt = page.scroll.offset;

    await _drag(tester, _besideWheel);

    expect(page.wheelTurned, isFalse);
    expect(page.scroll.offset, greaterThan(stoppedAt + 50));
  }, variant: phones);

  testWidgets('a tap on a wheel only stops the page', (tester) async {
    final page = _Page();
    await page.pump(tester);
    await page.flingAndSlowTo(tester, 100);
    final stoppedAt = page.scroll.offset;

    await tester.tapAt(_onWheel);
    await tester.pumpAndSettle();

    expect(page.wheelTurned, isFalse);
    expect(page.scroll.offset, moreOrLessEquals(stoppedAt, epsilon: 1));
  }, variant: phones);

  testWidgets('a wheel under something else is not caught', (tester) async {
    final page = _Page();
    await page.pump(tester, covered: true);
    await page.flingAndSlowTo(tester, 100);

    await _drag(tester, _onWheel);

    expect(page.wheelTurned, isFalse);
  }, variant: phones);

  testWidgets('on a page that stands the wheel turns as ever', (tester) async {
    final page = _Page();
    await page.pump(tester);

    await _drag(tester, _onWheel);

    expect(
      page.wheels.where((wheel) => wheel.selectedItem != 20),
      hasLength(1),
    );
    expect(page.scroll.offset, 0);
  }, variant: phones);
}
