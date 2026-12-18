import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:gym_force/features/kpi/domain/entities/training_history.dart';
import 'package:gym_force/features/kpi/domain/entities/weight_measurement.dart';
import 'package:gym_force/features/kpi/domain/enums/body_part.dart';
import 'package:gym_force/features/kpi/presentation/screens/layouts/kpi_overview/kpi_overview_layout.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/measure_tabs.dart';
import 'package:gym_force/features/setting/domain/entities/food_settings.dart';
import 'package:gym_force/features/setting/domain/entities/kpi_settings.dart';
import 'package:gym_force/features/setting/domain/entities/sleep_settings.dart';
import 'package:gym_force/features/setting/domain/entities/supplement.dart';
import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/domain/entities/training_week.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/food_settings/food_settings_layout.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/kpi_settings/kpi_settings_layout.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/profile/profile_layout.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/sleep_settings/sleep_settings_layout.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/training_settings/training_settings_layout.dart';
import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/domain/entities/training_session.dart'
    show TrainingSession;
import 'package:gym_force/features/training/domain/enums/set_rating.dart';
import 'package:gym_force/features/training/presentation/screens/layouts/training_session/training_session_layout.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/finish_dialog.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/profile/domain/entities/user_profile.dart';
import 'package:material_ui/material_ui.dart';

import '../support/test_app.dart';

void main() {
  final today = DateTime(2026, 12, 18);

  void usePhoneSize(WidgetTester tester) {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 740);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
  }

  testWidgets('Profile changes language without remounting', (tester) async {
    usePhoneSize(tester);
    final chosen = ValueNotifier(LanguageChoice.polish);
    addTearDown(chosen.dispose);

    await tester.pumpWidget(
      ValueListenableBuilder(
        valueListenable: chosen,
        builder: (context, choice, _) => TestApp(
          locale: Locale(choice.resolve(const ['pl'])),
          home: Scaffold(
            body: ProfileLayout(
              profile: const UserProfile(firstName: 'Łukasz', lastName: 'Test'),
              today: today,
              onStartDateChanged: (_) {},
              sleepSummary: null,
              foodSummary: null,
              trainingSummary: null,
              kpiSummary: null,
              planSummaries: const {TrainingPlanId.a: 'Nogi'},
              onSleepSettingsOpened: () {},
              onFoodSettingsOpened: () {},
              onTrainingSettingsOpened: () {},
              onKpiSettingsOpened: () {},
              onPlanOpened: (_) {},
              onPlansImported: () {},
              language: choice,
              onLanguageChosen: (next) => chosen.value = next,
              onBack: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final profile = tester.element(find.byType(ProfileLayout));
    expect(find.text('Profil'), findsOneWidget);
    expect(find.text('Trening A'), findsOneWidget);

    await tester.ensureVisible(find.text('English'));
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(tester.element(find.byType(ProfileLayout)), same(profile));
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Workout A'), findsOneWidget);
    expect(find.text('Łukasz'), findsOneWidget);
    expect(find.text('Nogi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('KPI tabs, table and chart fit a narrow phone', (tester) async {
    usePhoneSize(tester);
    final data = KpiOverviewData(
      planStartDate: today.subtract(const Duration(days: 8)),
      showPreviousPhotos: false,
      photosEveryDays: 14,
      weights: [WeightMeasurement(date: today, grams: 81500)],
      circumferences: [
        CircumferenceMeasurement(date: today, part: BodyPart.waist, mm: 812),
      ],
      history: TrainingHistory(
        trainings: [
          LoggedTraining(
            date: today,
            planId: 'A',
            isMissed: false,
            exercises: const [
              LoggedExercise(
                id: 'legs',
                name: 'Wyciskanie na suwnicy',
                planId: 'A',
                position: 0,
                sets: [LoggedSet(weightGrams: 102500, reps: 12)],
              ),
            ],
          ),
        ],
        planFocus: const {'A': 'Nogi'},
      ),
      photos: const [],
    );

    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        TestApp(
          key: ValueKey(locale),
          locale: locale,
          home: Scaffold(
            body: KpiOverviewLayout(
              today: today,
              data: data,
              onPhotoRemoved: (_) {},
              onRetry: () {},
              onBack: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l10n = lookupAppLocalizations(locale);
      expect(find.text(l10n.kpiOverviewPlanWeek(2, 12)), findsOneWidget);
      for (final tab in MeasureTab.values.skip(1)) {
        final tabLabel = find.descendant(
          of: find.byType(MeasureTabs),
          matching: find.text(tab.label(l10n)),
        );
        await tester.tap(tabLabel);
        await tester.pumpAndSettle();
        if (tab == MeasureTab.strength) {
          expect(
            find.textContaining(l10n.commonTrainingPlanName('A')),
            findsOneWidget,
          );
          await tester.tap(find.text(l10n.kpiStrengthChart));
          await tester.pumpAndSettle();
        }
        expect(
          tester.takeException(),
          isNull,
          reason: '${locale.languageCode} $tab',
        );
      }
    }
  });

  testWidgets('settings screens fit a narrow phone in all languages', (
    tester,
  ) async {
    usePhoneSize(tester);
    final supplement = Supplement.blank(
      id: 'sample',
      others: const [],
    ).copyWith(name: 'Kreatyna', reminderMinuteOfDay: 480);

    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      final screens = <(String, Widget)>[
        (
          l10n.sleepAreaName,
          SleepSettingsLayout(
            settings: SleepSettings.initial,
            onGoalChanged: (_) {},
            onFallAsleepChanged: (_) {},
            onRetry: () {},
            onBack: () {},
          ),
        ),
        (
          l10n.foodAreaName,
          FoodSettingsLayout(
            settings: FoodSettings.initial,
            supplements: [
              supplement,
              Supplement.blank(id: 'other', others: [supplement]),
            ],
            onCaloriesChanged: (_) {},
            onProteinChanged: (_) {},
            onCarbsChanged: (_) {},
            onFatChanged: (_) {},
            onWaterGlassesChanged: (_) {},
            onGlassChanged: (_) {},
            onSupplementAdded: () {},
            onSupplementNameChanged: (_, _) {},
            onSupplementDoseChanged: (_, _) {},
            onSupplementReminderChanged: (_, _) {},
            onSupplementLookOpened: (_) {},
            onSupplementDeleted: (_) {},
            onRetry: () {},
            onBack: () {},
          ),
        ),
        (
          l10n.trainingAreaName,
          TrainingSettingsLayout(
            week: TrainingWeek.initial(TrainingWeek.startOf(today)),
            onTrainingCountChanged: (_) {},
            onDayToggled: (_) {},
            onStartTimeChanged: (_, _) {},
            onRetry: () {},
            onBack: () {},
          ),
        ),
        (
          l10n.kpiAreaName,
          KpiSettingsLayout(
            settings: KpiSettings.initial,
            today: today,
            onChanged: (_) {},
            onRetry: () {},
            onBack: () {},
          ),
        ),
      ];

      for (final (title, screen) in screens) {
        await tester.pumpWidget(
          TestApp(
            locale: locale,
            home: Scaffold(body: screen),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(title), findsOneWidget);
        expect(
          tester.takeException(),
          isNull,
          reason: '${locale.languageCode} $title',
        );
      }
    }
  });

  testWidgets('training session and finish dialog fit a narrow phone', (
    tester,
  ) async {
    usePhoneSize(tester);
    final session = TrainingSession(
      id: 'session',
      plan: SessionPlan(
        letter: 'A',
        focus: 'Nogi',
        exercises: [
          SessionExercise(
            id: 'exercise',
            name: 'Wiosłowanie',
            sets: 2,
            reps: '8–10',
            restSeconds: 90,
            history: [
              PastExercise(
                date: today,
                sets: const [
                  PastSet(weightKg: 82.5, reps: 10, rating: SetRating.right),
                ],
              ),
            ],
          ),
        ],
      ),
    );
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        TestApp(
          key: ValueKey(locale),
          locale: locale,
          home: Scaffold(
            body: Builder(
              builder: (context) => TrainingSessionLayout(
                session: session,
                now: today,
                onBack: () {},
                onFinish: () =>
                    showFinishDialog(context, setsLeft: session.setsLeft),
                onExerciseOpened: (_) {},
                onSetSaved: (_, _, _) {},
                onRated: (_, _, _) {},
                onRestChanged: (_, _, _) {},
                onRestSkipped: (_, _) {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l10n = lookupAppLocalizations(locale);
      expect(find.text(l10n.commonTrainingPlanName('A')), findsOneWidget);
      expect(
        tester.takeException(),
        isNull,
        reason: 'Workout in ${locale.languageCode}',
      );
      await tester.tap(find.text(l10n.trainingSessionFinish));
      await tester.pumpAndSettle();
      expect(find.text(l10n.trainingFinishMessage(2)), findsOneWidget);
      expect(
        tester.takeException(),
        isNull,
        reason: 'Finish dialog in ${locale.languageCode}',
      );
    }
  });
}
