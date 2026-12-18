import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/app/routing/app_router.dart';
import 'package:gym_force/dev/demo_build.dart';
import 'package:gym_force/dev/demo_frame.dart';
import 'package:material_ui/material_ui.dart';

class GymForceApp extends ConsumerWidget {
  const GymForceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: 'Gym Force',
    routerConfig: ref.watch(appRouterProvider),
    locale: const Locale('pl'),
    supportedLocales: const [Locale('pl')],
    // Covers the Widgets, Material and Cupertino strings.
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    // Around the screens and their dialogs, so these stay in the phone too.
    builder: demoBuild
        ? (context, child) => DemoFrame(child: child ?? const SizedBox())
        : null,
  );
}
