import 'dart:async';

import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/account/domain/entities/account.dart';
import 'package:gym_force/shared/account/domain/errors/sign_in_errors.dart';
import 'package:gym_force/shared/account/domain/repositories/account_repository.dart';

/// An account service kept in memory: any address gets a code, and only
/// [code] signs in.
class FakeAccountRepository implements AccountRepository {
  FakeAccountRepository({this.code = '123456'});

  final String code;
  final _changes = StreamController<Account?>.broadcast();

  /// The addresses a code was sent to.
  final List<String> codesSentTo = [];

  /// While set, sending a code fails with it.
  AppError? sendFailure;

  @override
  Account? current;

  @override
  Stream<Account?> watch() async* {
    yield current;
    yield* _changes.stream;
  }

  @override
  Future<Result<void>> sendCode(String email) async {
    if (sendFailure case final failure?) return Err(failure);
    codesSentTo.add(email);
    return const Ok(null);
  }

  @override
  Future<Result<void>> signIn(String email, String code) async {
    if (code != this.code) return const Err(InvalidSignInCodeError());
    _set(Account(id: 'account', email: email));
    return const Ok(null);
  }

  @override
  Future<Result<void>> signOut() async {
    _set(null);
    return const Ok(null);
  }

  void _set(Account? account) {
    current = account;
    _changes.add(account);
  }
}
