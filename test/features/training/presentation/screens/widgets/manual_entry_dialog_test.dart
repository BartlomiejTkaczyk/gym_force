import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/manual_entry_dialog.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/test_app.dart';

void main() {
  for (final (language, initial, entered, save) in [
    ('pl', '82,5', '83,25', 'Zapisz'),
    ('en', '82.5', '83.25', 'Save'),
  ]) {
    testWidgets('manual entry formats and saves the weight in $language', (
      tester,
    ) async {
      SetResult? saved;
      await tester.pumpWidget(
        TestApp(
          locale: Locale(language),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  saved = await showManualEntryDialog(
                    context,
                    number: 2,
                    start: (weightKg: 82.5, reps: 10),
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final weight = find.byType(TextField).first;
      expect(tester.widget<TextField>(weight).controller!.text, initial);
      await tester.enterText(weight, entered);
      await tester.pump();
      await tester.tap(find.text(save));
      await tester.pumpAndSettle();

      expect(saved, (weightKg: 83.25, reps: 10));
    });
  }
}
