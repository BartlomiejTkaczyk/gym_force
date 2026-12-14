/// Which Supabase project the app talks to. Given when the app is built:
/// `--dart-define=SUPABASE_URL=…` and
/// `--dart-define=SUPABASE_PUBLISHABLE_KEY=…`, or both in a file passed with
/// `--dart-define-from-file`.
final class SupabaseConfig {
  const SupabaseConfig({required this.url, required this.publishableKey});

  final String url;

  /// The key meant for apps. It may be read from the app: what a signed-in
  /// user can reach is decided on the server, row by row.
  final String publishableKey;

  /// The project of this build; null in a build made without one. Such a
  /// build has no account and keeps its data on the device only.
  static SupabaseConfig? fromEnvironment() {
    const url = String.fromEnvironment('SUPABASE_URL');
    const publishableKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
    if (url.isEmpty || publishableKey.isEmpty) return null;
    return const SupabaseConfig(url: url, publishableKey: publishableKey);
  }
}
