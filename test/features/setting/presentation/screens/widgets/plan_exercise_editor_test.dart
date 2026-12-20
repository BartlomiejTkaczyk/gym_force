import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/plan_exercise_editor.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../support/test_app.dart';

void main() {
  testWidgets('the open exercise editor fits and follows the app language', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 740);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final exercise = PlanExercise.added(
      'exercise',
      name: 'Wiosłowanie',
    ).copyWith(howTo: 'Usiądź prosto.');

    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        TestApp(
          locale: locale,
          home: Scaffold(
            body: SingleChildScrollView(
              child: PlanExerciseEditor(
                exercise: exercise,
                number: 1,
                open: true,
                onToggled: () {},
                onChanged: (_) {},
                onMovedUp: () {},
                onMovedDown: () {},
                onRemoved: () {},
                onPhotosAdded: () {},
                onPhotoReplaced: (_) {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final l10n = lookupAppLocalizations(locale);
      expect(find.text(l10n.settingPlanMoveUp), findsOneWidget);
      expect(find.text(l10n.settingPlanSetTarget(3, '10')), findsOneWidget);
      expect(find.text('Wiosłowanie'), findsWidgets);
      expect(tester.takeException(), isNull, reason: locale.languageCode);
    }
  });
}
