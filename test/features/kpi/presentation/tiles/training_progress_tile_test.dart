import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/kpi/domain/entities/training_history.dart';
import 'package:gym_force/features/kpi/presentation/providers/training_history_provider.dart';
import 'package:gym_force/features/kpi/presentation/tiles/training_progress_tile/training_progress_tile.dart';
import 'package:gym_force/shared/ui/extra_glow.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

LoggedTraining _trainingA(int day, double kg, {bool isExtra = false}) =>
    LoggedTraining(
      date: DateTime(2026, 12, day),
      planId: 'A',
      isMissed: false,
      isExtra: isExtra,
      exercises: [
        LoggedExercise(
          id: 'squat',
          name: 'Przysiad',
          planId: 'A',
          position: 0,
          sets: [LoggedSet(weightGrams: (kg * 1000).round(), reps: 10)],
        ),
      ],
    );

void main() {
  setUpAll(() => initializeDateFormatting('pl'));

  testWidgets('marks an extra training with a glow and a word', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          trainingHistoryProvider.overrideWithValue(
            AsyncData(
              TrainingHistory(
                trainings: [
                  _trainingA(14, 60),
                  _trainingA(17, 62.5, isExtra: true),
                ],
                planFocus: const {},
              ),
            ),
          ),
        ],
        child: const MaterialApp(
          locale: Locale('pl'),
          supportedLocales: [Locale('pl')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: Scaffold(body: TrainingProgressTile()),
        ),
      ),
    );

    expect(find.byType(ExtraGlow), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        '17 gru, Trening A, ekstra: progres – lepiej w 1 '
        'z 1 ćwiczeń',
      ),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(
        '14 gru, Trening A: pierwszy trening – dobry start',
      ),
      findsOneWidget,
    );
  });
}
