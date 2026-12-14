import 'package:freezed_annotation/freezed_annotation.dart';

part 'account.freezed.dart';

/// The account the user is signed in to. Its data is kept on the server and
/// exchanged with every device signed in to it.
@freezed
abstract class Account with _$Account {
  const factory Account({
    /// The account's id on the server.
    required String id,

    /// The address the sign-in codes go to.
    required String email,
  }) = _Account;
}
