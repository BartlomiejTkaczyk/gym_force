import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/ui/wheel/wheel.dart';
import 'package:gym_force/shared/ui/wheel/wheel_row.dart';
import 'package:material_ui/material_ui.dart';

/// The wheels of a set's result, kilograms and repetitions, in a page that
/// scrolls.
class _Wheels {
  final scroll = ScrollController();
  final weights = FixedExtentScrollController(initialItem: 20);
  final reps = FixedExtentScrollController(initialItem: 20);

  Future<void> pump(WidgetTester tester, {bool pickOnTap = false}) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(scroll.dispose);
    addTearDown(weights.dispose);
    addTearDown(reps.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            controller: scroll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 200),
                Center(
                  child: SizedBox(
                    width: 240,
                    child: WheelRow(
                      wheels: [
                        Wheel(
                          flex: 23,
                          controller: weights,
                          values: [for (var i = 0; i < 41; i++) '$i'],
                          unit: 'kg',
                          unitWidth: 36,
                          label: 'Ciężar',
                          onChanged: (_) {},
                          pickOnTap: pickOnTap,
                        ),
                        Wheel(
                          flex: 20,
                          controller: reps,
                          values: [for (var i = 0; i < 41; i++) '$i'],
                          unit: 'powt.',
                          unitWidth: 48,
                          label: 'Powtórzenia',
                          onChanged: (_) {},
                          pickOnTap: pickOnTap,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 2000),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Which of the wheels a finger dragged up from [from] has turned.
  Future<String> turnedFrom(WidgetTester tester, Offset from) async {
    weights.jumpToItem(20);
    reps.jumpToItem(20);
    scroll.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.dragFrom(from, const Offset(0, -60));
    await tester.pumpAndSettle();
    return [
      if (weights.selectedItem != 20) 'weights',
      if (reps.selectedItem != 20) 'reps',
      if (scroll.offset != 0) 'page',
    ].join(' and ');
  }
}

void main() {
  testWidgets('a finger on the unit turns the wheel of that unit', (
    tester,
  ) async {
    final wheels = _Wheels();
    await wheels.pump(tester);

    expect(
      await wheels.turnedFrom(tester, tester.getCenter(find.text('kg'))),
      'weights',
    );
    expect(
      await wheels.turnedFrom(tester, tester.getCenter(find.text('powt.'))),
      'reps',
    );
  });

  testWidgets('the wheels take the whole width of the row between them', (
    tester,
  ) async {
    final wheels = _Wheels();
    await wheels.pump(tester);
    final row = tester.getRect(find.byType(WheelRow));
    // Where the wheel of the repetitions starts: 23 parts of 43 in.
    final border = row.left + row.width * 23 / 43;

    for (var x = row.left + 2; x < row.right; x += 4) {
      if ((x - border).abs() < 1) continue;
      expect(
        await wheels.turnedFrom(tester, Offset(x, row.center.dy)),
        x < border ? 'weights' : 'reps',
        reason: 'a finger ${x - row.left} px into the row',
      );
    }
    expect(
      await wheels.turnedFrom(tester, Offset(row.right + 10, row.center.dy)),
      'page',
    );
  });

  testWidgets('a tap turns the wheel to a value, but not on its unit', (
    tester,
  ) async {
    final wheels = _Wheels();
    await wheels.pump(tester, pickOnTap: true);
    final unit = tester.getCenter(find.text('kg'));

    // The value under the band.
    await tester.tapAt(tester.getCenter(find.text('21').first));
    await tester.pumpAndSettle();
    expect(wheels.weights.selectedItem, 21);

    // Beside the same value, on the height of the unit's column.
    await tester.tapAt(unit + const Offset(0, Wheel.rowHeight));
    await tester.pumpAndSettle();
    expect(wheels.weights.selectedItem, 21);
  });

  testWidgets('without pickOnTap a tap on a value leaves the wheel', (
    tester,
  ) async {
    final wheels = _Wheels();
    await wheels.pump(tester);

    await tester.tapAt(tester.getCenter(find.text('21').first));
    await tester.pumpAndSettle();

    expect(wheels.weights.selectedItem, 20);
  });
}
