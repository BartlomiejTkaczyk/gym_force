import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// The app's frame for a widget under test, in Polish: the language the
/// tests look for texts in. Without it a test runs in the test machine's
/// en-US.
class TestApp extends StatelessWidget {
  const TestApp({super.key, required this.home});

  final Widget home;

  @override
  Widget build(BuildContext context) => MaterialApp(
    locale: const Locale('pl'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: appLocalizationsDelegates,
    home: home,
  );
}
