import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/kpi/domain/entities/weight_measurement.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/weight_card.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/test_app.dart';

void main() {
  testWidgets('the latest weight and its date follow the app language', (
    tester,
  ) async {
    final weights = [
      WeightMeasurement(date: DateTime(2026, 12, 17), grams: 81200),
      WeightMeasurement(date: DateTime(2026, 12, 18), grams: 81500),
    ];

    for (final (language, measurement) in [
      ('pl', 'Ostatni pomiar: 81,5 kg, 18 gru'),
      ('en', 'Last measurement: 81.5 kg, Dec 18'),
    ]) {
      await tester.pumpWidget(
        TestApp(
          locale: Locale(language),
          home: Scaffold(body: WeightCard(weights: weights)),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(measurement), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
