import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/app/routing/app_router.dart';
import 'package:material_ui/material_ui.dart';

class HealthForceApp extends ConsumerWidget {
  const HealthForceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: 'Health Force',
    routerConfig: ref.watch(appRouterProvider),
    locale: const Locale('pl'),
    supportedLocales: const [Locale('pl')],
    // Covers the Widgets, Material and Cupertino strings.
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
  );
}
