import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/account/domain/entities/account.dart';
import 'package:gym_force/shared/account/infrastructure/repositories/supabase_account_repository.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// A real auth client, with a server that answers every request at once.
void main() {
  const account = Account(id: 'user-1', email: 'ola@example.com');

  late GoTrueClient auth;
  late SupabaseAccountRepository accounts;

  setUp(() {
    auth = GoTrueClient(
      url: 'http://localhost/auth/v1',
      autoRefreshToken: false,
      httpClient: MockClient(_answer),
    );
    addTearDown(auth.dispose);
    accounts = SupabaseAccountRepository(auth);
  });

  /// Everything [accounts] emits from now on.
  List<Account?> listen() {
    final seen = <Account?>[];
    final subscription = accounts.watch().listen(seen.add);
    addTearDown(subscription.cancel);
    return seen;
  }

  test('a renewed session is not a new sign-in', () async {
    final seen = listen();

    await accounts.signIn(account.email, '123456');
    await auth.refreshSession();
    await auth.refreshSession();
    await pumpEventQueue();

    expect(seen, [null, account]);
  });

  test('a listener coming later hears the account once', () async {
    await accounts.signIn(account.email, '123456');
    await auth.refreshSession();

    // The client replays every past event to it.
    final seen = listen();
    await pumpEventQueue();

    expect(seen, [account]);
  });

  test('signing out and in again is heard each time', () async {
    final seen = listen();

    await accounts.signIn(account.email, '123456');
    await accounts.signOut();
    await accounts.signIn(account.email, '123456');
    await pumpEventQueue();

    expect(seen, [null, account, null, account]);
  });
}

/// A new session of the same user, for a code and for a renewal; nothing
/// for a sign-out.
Future<Response> _answer(Request request) async {
  if (request.url.path.endsWith('/logout')) return Response('', 204);
  return Response(
    jsonEncode({
      'access_token': 'access-${DateTime.now().microsecondsSinceEpoch}',
      'token_type': 'bearer',
      'expires_in': 3600,
      'expires_at': DateTime.now().millisecondsSinceEpoch ~/ 1000 + 3600,
      'refresh_token': 'refresh',
      'user': {
        'id': 'user-1',
        'aud': 'authenticated',
        'email': 'ola@example.com',
        'created_at': '2026-12-14T00:00:00Z',
        'app_metadata': <String, Object?>{},
        'user_metadata': <String, Object?>{},
      },
    }),
    200,
    headers: {'content-type': 'application/json'},
  );
}
