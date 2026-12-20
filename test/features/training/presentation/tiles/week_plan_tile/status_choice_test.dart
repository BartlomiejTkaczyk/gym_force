import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';
import 'package:gym_force/features/training/presentation/tiles/week_plan_tile/status_choice.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/test_app.dart';

void main() {
  testWidgets('the workout status choices fit the tile in all languages', (
    tester,
  ) async {
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        TestApp(
          locale: locale,
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 252,
                child: StatusChoice(
                  status: WeekTrainingStatus.planned,
                  dayLabel: '27',
                  tipX: 25,
                  onChosen: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final l10n = lookupAppLocalizations(locale);
      expect(find.text(l10n.trainingWeekStatusPlanned), findsOneWidget);
      expect(find.text(l10n.trainingWeekStatusDone), findsOneWidget);
      expect(find.text(l10n.trainingWeekStatusMissed), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  test('the Polish drop hint uses the destination weekday’s accusative', () {
    final pl = lookupAppLocalizations(const Locale('pl'));
    final en = lookupAppLocalizations(const Locale('en'));

    expect(
      pl.trainingWeekDropOnDay('weekday3', 'środa'),
      'Upuść, żeby ustawić trening na środę.',
    );
    expect(
      en.trainingWeekDropOnDay('weekday3', 'Wednesday'),
      'Release to schedule the workout for Wednesday.',
    );
  });
}
