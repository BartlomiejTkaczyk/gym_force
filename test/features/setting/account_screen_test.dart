import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/features/setting/presentation/screens/account_screen.dart';
import 'package:gym_force/shared/account/di/account_repository_provider.dart';
import 'package:gym_force/shared/account/domain/entities/account.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_account_repository.dart';
import '../../support/test_app.dart';

void main() {
  late FakeAccountRepository accounts;

  setUp(() => accounts = FakeAccountRepository());

  Future<void> pumpScreen(WidgetTester tester) async {
    final container = ProviderContainer.test(
      overrides: [
        accountRepositoryProvider.overrideWithValue(accounts),
        // The real one keeps a timer running until midnight.
        todayProvider.overrideWithValue(DateTime(2026, 12, 14)),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: TestApp(home: AccountScreen(onBack: () {})),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump();
  }

  Future<void> tap(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  testWidgets('signs in with the code sent to the address', (tester) async {
    await pumpScreen(tester);

    await type(tester, ' ola@example.com ');
    await tap(tester, 'Wyślij kod');

    expect(accounts.codesSentTo, ['ola@example.com']);
    expect(find.text('Kod wysłaliśmy na adres ola@example.com.'), findsOne);
    // The field of the code starts empty, not with the address.
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '',
    );

    await type(tester, '123456');
    await tap(tester, 'Zaloguj');

    expect(
      accounts.current,
      const Account(id: 'account', email: 'ola@example.com'),
    );
    expect(find.text('Zalogowano'), findsOne);
    expect(find.text('ola@example.com'), findsOne);
    expect(find.text('Jeszcze nie zsynchronizowano'), findsOne);
  });

  testWidgets('asks for a real address before sending a code', (tester) async {
    await pumpScreen(tester);

    await type(tester, 'ola');
    await tap(tester, 'Wyślij kod');

    expect(accounts.codesSentTo, isEmpty);
    expect(find.text('Wpisz swój adres e-mail.'), findsOne);
  });

  testWidgets('says why a code could not be sent', (tester) async {
    accounts.sendFailure = const NetworkError();
    await pumpScreen(tester);

    await type(tester, 'ola@example.com');
    await tap(tester, 'Wyślij kod');

    expect(find.text('Brak połączenia z internetem.'), findsOne);
    expect(find.text('Wyślij kod'), findsOne);
  });

  testWidgets('a wrong code keeps the form and says so', (tester) async {
    await pumpScreen(tester);
    await type(tester, 'ola@example.com');
    await tap(tester, 'Wyślij kod');

    await type(tester, '000000');
    await tap(tester, 'Zaloguj');

    expect(accounts.current, isNull);
    expect(find.text('Kod jest błędny albo już wygasł.'), findsOne);
    expect(find.text('Zaloguj'), findsOne);
  });

  testWidgets('the address can be corrected after a code was sent', (
    tester,
  ) async {
    await pumpScreen(tester);
    await type(tester, 'ola@example.com');
    await tap(tester, 'Wyślij kod');

    await tap(tester, 'Zmień adres');

    expect(find.text('Wyślij kod'), findsOne);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'ola@example.com',
    );
  });

  testWidgets('signing out goes back to the address', (tester) async {
    accounts.current = const Account(id: 'account', email: 'ola@example.com');
    await pumpScreen(tester);
    expect(find.text('Zalogowano'), findsOne);

    await tap(tester, 'Wyloguj');

    expect(accounts.current, isNull);
    expect(find.text('Wyślij kod'), findsOne);
  });
}
