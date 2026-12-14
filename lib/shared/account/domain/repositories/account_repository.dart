import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/account/domain/entities/account.dart';

/// Signing in to the user's account and out of it. Signing in takes no
/// password: a code is sent to the e-mail address.
abstract interface class AccountRepository {
  /// The account signed in now; null while signed out. Known without
  /// waiting, also without a connection.
  Account? get current;

  /// The account now and after every sign-in and sign-out; null while
  /// signed out. Emits only when the account differs from the one before.
  Stream<Account?> watch();

  /// Sends a sign-in code to [email]. An address used for the first time
  /// gets a new account.
  Future<Result<void>> sendCode(String email);

  /// Signs in with the [code] sent to [email].
  Future<Result<void>> signIn(String email, String code);

  /// Signs this device out. The data stored on it stays.
  Future<Result<void>> signOut();
}
