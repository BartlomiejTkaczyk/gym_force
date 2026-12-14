import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'supabase_client_provider.g.dart';

/// The connection to the Supabase project; null in a build made without one
/// or when it could not be started.
///
/// Bootstrap starts the connection and overrides this provider with it.
@Riverpod(keepAlive: true)
SupabaseClient? supabaseClient(Ref ref) => null;
