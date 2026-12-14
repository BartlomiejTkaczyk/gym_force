import 'dart:async';

import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/account/domain/entities/account.dart';
import 'package:gym_force/shared/account/domain/errors/sign_in_errors.dart';
import 'package:gym_force/shared/account/domain/repositories/account_repository.dart';
import 'package:gym_force/shared/supabase/supabase_errors.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Signs in with Supabase Auth, by a code sent to the e-mail address. The
/// session is kept on the device and renewed by the Supabase client.
class SupabaseAccountRepository implements AccountRepository {
  const SupabaseAccountRepository(this._auth);

  final GoTrueClient _auth;

  /// How long a request may take before it counts as failed.
  static const _timeout = Duration(seconds: 30);

  @override
  Account? get current => _toAccount(_auth.currentUser);

  @override
  Stream<Account?> watch() => _everyAccount().distinct();

  /// The account now, then again after every event of the auth client:
  /// also after one that leaves the same account signed in, like a renewed
  /// session, and after each past event, which the client replays to a new
  /// listener.
  Stream<Account?> _everyAccount() async* {
    yield current;
    // A failed renewal of the session is not a change of the account: the
    // user stays signed in until the client signs them out.
    yield* _auth.onAuthStateChange
        .handleError((Object _) {})
        .map((state) => _toAccount(state.session?.user));
  }

  @override
  Future<Result<void>> sendCode(String email) => runSupabase(
    () => _auth.signInWithOtp(email: email).timeout(_timeout),
    recognize: _recognize,
  );

  @override
  Future<Result<void>> signIn(String email, String code) =>
      runSupabase(() async {
        await _auth
            .verifyOTP(email: email, token: code, type: OtpType.email)
            .timeout(_timeout);
      }, recognize: _recognize);

  @override
  Future<Result<void>> signOut() => runSupabase(() async {
    try {
      await _auth.signOut().timeout(_timeout);
    } on AuthRetryableFetchException {
      // The device is signed out by now; only telling the server failed.
    } on TimeoutException {
      // As above.
    }
  });

  static Account? _toAccount(User? user) =>
      user == null ? null : Account(id: user.id, email: user.email ?? '');

  /// The sign-in failures the user can do something about.
  static AppError? _recognize(Object error, StackTrace stackTrace) =>
      switch (error) {
        AuthException(code: 'otp_expired') => InvalidSignInCodeError(
          cause: error,
          stackTrace: stackTrace,
        ),
        AuthException(code: 'email_address_invalid' || 'validation_failed') =>
          InvalidEmailError(cause: error, stackTrace: stackTrace),
        AuthException(statusCode: '429') => TooManySignInAttemptsError(
          cause: error,
          stackTrace: stackTrace,
        ),
        _ => null,
      };
}
