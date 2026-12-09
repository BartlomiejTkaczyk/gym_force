import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:health_force_mockup/app/routing/routes.dart';
import 'package:health_force_mockup/features/home/presentation/screens/home_screen.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_plan.dart';
import 'package:health_force_mockup/features/setting/presentation/screens/food_settings_screen.dart';
import 'package:health_force_mockup/features/setting/presentation/screens/profile_screen.dart';
import 'package:health_force_mockup/features/setting/presentation/screens/sleep_settings_screen.dart';
import 'package:health_force_mockup/features/setting/presentation/screens/training_plan_screen.dart';
import 'package:health_force_mockup/features/setting/presentation/screens/training_settings_screen.dart';
import 'package:health_force_mockup/features/training/presentation/screens/training_session_screen.dart';
import 'package:health_force_mockup/shared/day_areas/day_areas_provider.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker_flutter/talker_flutter.dart';

part 'app_router.g.dart';

/// Every screen has its own path, so it can be opened from the browser's
/// address bar during development.
///
/// Home has a path per selected Area (`/home`, `/home/<areaId>`). Both routes
/// build the same page, so selecting an Area changes the path but keeps the
/// screen.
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
        path: Routes.trainingSession,
        builder: (context, state) {
          // Opened straight from the address bar, it has nothing under it.
          void leave() =>
              context.canPop() ? context.pop() : context.go(Routes.home);
          return TrainingSessionScreen(onBack: leave, onFinished: leave);
        },
      ),
      GoRoute(
        path: Routes.profile,
        builder: (context, state) => ProfileScreen(
          onSleepSettingsOpened: () => context.push(Routes.sleepSettings),
          onFoodSettingsOpened: () => context.push(Routes.foodSettings),
          onTrainingSettingsOpened: () => context.push(Routes.trainingSettings),
          onPlanOpened: (id) => context.push(Routes.trainingPlan(id.letter)),
          // Opened straight from the address bar, it has nothing under it.
          onBack: () =>
              context.canPop() ? context.pop() : context.go(Routes.home),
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

/// The same key on both Home routes makes the navigator update the page in
/// place instead of opening a new one.
Page<void> _homePage(BuildContext context, String? areaId) => NoTransitionPage(
  key: const ValueKey('home'),
  child: HomeScreen(
    selectedAreaId: areaId,
    onAreaSelected: (id) =>
        context.go(id == null ? Routes.home : Routes.homeArea(id)),
    onProfileOpened: () => context.push(Routes.profile),
  ),
);
