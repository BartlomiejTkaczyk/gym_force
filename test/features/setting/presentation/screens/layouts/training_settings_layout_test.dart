import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/setting/domain/entities/training_week.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/training_settings/training_settings_layout.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/test_app.dart';

void main() {
  testWidgets('sets the number of trainings and the hours, not the days', (
    tester,
  ) async {
    await tester.pumpWidget(
      TestApp(
        home: Scaffold(
          body: TrainingSettingsLayout(
            week: TrainingWeek(
              start: DateTime(2026, 12, 14),
              trainingCount: 4,
              days: const [
                TrainingDay(
                  weekday: DateTime.wednesday,
                  startMinuteOfDay: 18 * 60,
                ),
              ],
            ),
            onTrainingCountChanged: (_) {},
            onStartTimeChanged: (_, _) {},
            onRetry: () {},
            onBack: () {},
          ),
        ),
      ),
    );

    expect(find.text('Liczba treningów'), findsOneWidget);
    expect(
      find.text('Nie mniej niż treningów ustawionych na dni'),
      findsOneWidget,
    );
    expect(find.text('Dni treningowe'), findsNothing);
    expect(find.text('Godziny'), findsOneWidget);
    expect(find.text('Środa'), findsOneWidget);
  });
}
