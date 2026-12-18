import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// The app's frame for a widget under test, in Polish unless [locale] says
/// otherwise: the language the tests look for texts in. Without it a test
/// runs in the test machine's en-US.
class TestApp extends StatelessWidget {
  const TestApp({
    super.key,
    this.locale = const Locale('pl'),
    required this.home,
  });

  final Locale locale;
  final Widget home;

  @override
  Widget build(BuildContext context) => MaterialApp(
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: appLocalizationsDelegates,
    home: home,
  );
}
