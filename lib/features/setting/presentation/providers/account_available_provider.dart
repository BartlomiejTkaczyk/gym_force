import 'package:gym_force/shared/account/di/account_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_available_provider.g.dart';

/// Whether this build can sign in to an account. One made without a
/// Supabase project cannot, and shows nothing about accounts.
@riverpod
bool accountAvailable(Ref ref) => ref.watch(accountRepositoryProvider) != null;
