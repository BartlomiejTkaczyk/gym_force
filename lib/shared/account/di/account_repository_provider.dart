import 'package:gym_force/shared/account/domain/repositories/account_repository.dart';
import 'package:gym_force/shared/account/infrastructure/repositories/supabase_account_repository.dart';
import 'package:gym_force/shared/supabase/supabase_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_repository_provider.g.dart';

/// Where the user signs in; null in a build without a Supabase project,
/// which has no account.
@Riverpod(keepAlive: true)
AccountRepository? accountRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return client == null ? null : SupabaseAccountRepository(client.auth);
}
