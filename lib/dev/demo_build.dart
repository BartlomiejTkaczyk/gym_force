/// Whether this is the demo for the browser, built with
/// `--dart-define=DEMO=true`. It starts with the sample data and shows the
/// app in a phone on a wide screen. A debug build alone is not the demo.
const demoBuild = bool.fromEnvironment('DEMO');
