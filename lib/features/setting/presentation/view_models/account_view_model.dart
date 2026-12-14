import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/account/di/account_repository_provider.dart';
import 'package:gym_force/shared/account/domain/entities/account.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_view_model.g.dart';

/// The account signed in, or null while signed out, with signing in and out.
///
/// In a build without a Supabase project there is no account: it stays
/// null and every action fails.
@riverpod
class AccountViewModel extends _$AccountViewModel {
  @override
  Stream<Account?> build() =>
      ref.watch(accountRepositoryProvider)?.watch() ?? Stream.value(null);

  /// Sends a sign-in code to [email].
  Future<Result<void>> sendCode(String email) async =>
      await ref.read(accountRepositoryProvider)?.sendCode(email.trim()) ??
      const Err(UnexpectedError());

  /// Signs in with the [code] sent to [email]. The account then shows by
  /// itself.
  Future<Result<void>> signIn(String email, String code) async =>
      await ref
          .read(accountRepositoryProvider)
          ?.signIn(email.trim(), code.trim()) ??
      const Err(UnexpectedError());

  /// Signs this device out. The data stored on it stays.
  Future<Result<void>> signOut() async =>
      await ref.read(accountRepositoryProvider)?.signOut() ??
      const Err(UnexpectedError());
}
