import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_force/app/routing/routes.dart';
import 'package:gym_force/dev/developer_mode_provider.dart';
import 'package:gym_force/dev/developer_screen.dart';
import 'package:gym_force/dev/sample_day_goals.dart';
import 'package:gym_force/features/home/presentation/screens/home_screen.dart';
import 'package:gym_force/features/kpi/presentation/screens/kpi_overview_screen.dart';
import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/presentation/screens/account_screen.dart';
import 'package:gym_force/features/setting/presentation/screens/food_settings_screen.dart';
import 'package:gym_force/features/setting/presentation/screens/kpi_settings_screen.dart';
import 'package:gym_force/features/setting/presentation/screens/profile_screen.dart';
import 'package:gym_force/features/setting/presentation/screens/sleep_settings_screen.dart';
import 'package:gym_force/features/setting/presentation/screens/training_plan_screen.dart';
import 'package:gym_force/features/setting/presentation/screens/training_settings_screen.dart';
import 'package:gym_force/features/training/presentation/screens/training_session_screen.dart';
import 'package:gym_force/shared/day_areas/day_areas_provider.dart';
import 'package:gym_force/shared/logging/app_log.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker_flutter/talker_flutter.dart';

part 'app_router.g.dart';

/// Every screen has its own path, so it can be opened from the browser's
/// address bar during development.
///
/// Home has a path per selected Area (`/home/<areaId>`); plain `/home`
/// selects the first one. Both routes build the same page, so selecting an
/// Area changes the path but keeps the screen.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // A screen opened on top of another (push) also shows its own path.
  GoRouter.optionURLReflectsImperativeAPIs = true;
  final router = GoRouter(
    initialLocation: Routes.home,
    observers: [TalkerRouteObserver(appLog)],
    redirect: (context, state) => state.uri.path == '/' ? Routes.home : null,
    routes: [
      GoRoute(
        path: Routes.home,
        pageBuilder: (context, state) => _homePage(context, null),
      ),
      GoRoute(
        path: '${Routes.home}/:areaId',
        // An unknown Area falls back to plain Home.
        redirect: (context, state) {
          final areaId = state.pathParameters['areaId'];
          final isKnown = ref
              .read(dayAreasProvider)
              .any((area) => area.id == areaId);
          return isKnown ? null : Routes.home;
        },
        pageBuilder: (context, state) =>
            _homePage(context, state.pathParameters['areaId']),
      ),
      GoRoute(
        path: '/training/:date',
        // A path without a proper date falls back to Home.
        redirect: (context, state) =>
            _dateOf(state.pathParameters['date']) == null ? Routes.home : null,
        builder: (context, state) {
          // Opened straight from the address bar, it has nothing under it.
          void leave() =>
              context.canPop() ? context.pop() : context.go(Routes.home);
          return TrainingSessionScreen(
            date: _dateOf(state.pathParameters['date'])!,
            onBack: leave,
            onFinished: leave,
          );
        },
      ),
      GoRoute(
        path: Routes.kpiOverview,
        builder: (context, state) => KpiOverviewScreen(
          // Opened straight from the address bar, it has nothing under it.
          onBack: () => context.canPop()
              ? context.pop()
              : context.go(Routes.homeArea('kpi')),
        ),
      ),
      GoRoute(
        path: Routes.profile,
        builder: (context, state) => Consumer(
          builder: (context, ref, _) {
            // Development tool: developer mode is joined to Profile here.
            final developerMode = ref.watch(developerModeProvider);
            return ProfileScreen(
              onSleepSettingsOpened: () => context.push(Routes.sleepSettings),
              onFoodSettingsOpened: () => context.push(Routes.foodSettings),
              onTrainingSettingsOpened: () =>
                  context.push(Routes.trainingSettings),
              onKpiSettingsOpened: () => context.push(Routes.kpiSettings),
              onPlanOpened: (id) =>
                  context.push(Routes.trainingPlan(id.letter)),
              onAccountOpened: () => context.push(Routes.account),
              // Opened straight from the address bar, it has nothing under
              // it.
              onBack: () =>
                  context.canPop() ? context.pop() : context.go(Routes.home),
              onDeveloperModeTurnedOn: developerMode
                  ? null
                  : ref.read(developerModeProvider.notifier).turnOn,
              onDeveloperOpened: developerMode
                  ? () => context.push(Routes.developer)
                  : null,
            );
          },
        ),
        routes: [
          GoRoute(
            path: 'sleep-settings',
            builder: (context, state) =>
                SleepSettingsScreen(onBack: context.pop),
          ),
          GoRoute(
            path: 'food-settings',
            builder: (context, state) =>
                FoodSettingsScreen(onBack: context.pop),
          ),
          GoRoute(
            path: 'training-settings',
            builder: (context, state) =>
                TrainingSettingsScreen(onBack: context.pop),
          ),
          GoRoute(
            path: 'kpi-settings',
            builder: (context, state) => KpiSettingsScreen(onBack: context.pop),
          ),
          GoRoute(
            path: 'account',
            builder: (context, state) => AccountScreen(onBack: context.pop),
          ),
          GoRoute(
            path: 'developer',
            // Only in developer mode; otherwise back to Profile.
            redirect: (context, state) =>
                ref.read(developerModeProvider) ? null : Routes.profile,
            builder: (context, state) => DeveloperScreen(onBack: context.pop),
          ),
          GoRoute(
            path: 'plans/:letter',
            // A plan other than A and B falls back to Profile.
            redirect: (context, state) =>
                TrainingPlanId.fromLetter(state.pathParameters['letter']) ==
                    null
                ? Routes.profile
                : null,
            builder: (context, state) => TrainingPlanScreen(
              planId: TrainingPlanId.fromLetter(
                state.pathParameters['letter'],
              )!,
              onBack: context.pop,
            ),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

/// The day [text] stands for in a path, as local midnight; null unless it
/// is a real date written as `RRRR-MM-DD`.
DateTime? _dateOf(String? text) {
  final parsed = text == null ? null : DateTime.tryParse(text);
  if (parsed == null) return null;
  final date = DateTime(parsed.year, parsed.month, parsed.day);
  // Also turns down a time of day, and a day past the end of its month.
  return Routes.dateText(date) == text ? date : null;
}

/// The same key on both Home routes makes the navigator update the page in
/// place instead of opening a new one.
Page<void> _homePage(BuildContext context, String? areaId) => NoTransitionPage(
  key: const ValueKey('home'),
  child: HomeScreen(
    selectedAreaId: areaId,
    onAreaSelected: (id) => context.go(Routes.homeArea(id)),
    onProfileOpened: () => context.push(Routes.profile),
    // Made up: the Areas do not tell yet how their goals went.
    goalsOf: sampleDayGoals,
  ),
);
