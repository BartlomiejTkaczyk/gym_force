import 'package:gym_force/shared/account/domain/entities/account.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:gym_force/shared/ui/settings/action_row.dart';
import 'package:gym_force/shared/ui/settings/link_row.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:gym_force/shared/ui/settings/settings_row.dart';
import 'package:gym_force/shared/ui/settings/settings_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of the account screen.
///
/// Signed out, it asks for the e-mail address and then for the code sent
/// to it. Signed in, it shows the account, how the exchange of data is
/// going, and the ways to exchange now and to sign out. Until [ready] it
/// shows only the header.
class AccountLayout extends StatelessWidget {
  const AccountLayout({
    super.key,
    required this.ready,
    required this.account,
    required this.email,
    required this.code,
    required this.codeSentTo,
    required this.busy,
    required this.onEmailChanged,
    required this.onCodeChanged,
    required this.onCodeRequested,
    required this.onSignedIn,
    required this.onEmailCorrected,
    required this.syncStatus,
    required this.onSyncRequested,
    required this.onSignedOut,
    required this.onBack,
  });

  /// Whether it is known if the user is signed in.
  final bool ready;

  /// Null while signed out.
  final Account? account;

  /// The address typed in.
  final String email;

  /// The code typed in.
  final String code;

  /// The address the code was sent to; null before a code is asked for.
  final String? codeSentTo;

  /// Whether a request is on its way; the actions wait for it.
  final bool busy;
  final ValueChanged<String> onEmailChanged;
  final ValueChanged<String> onCodeChanged;
  final VoidCallback onCodeRequested;
  final VoidCallback onSignedIn;

  /// Goes back from the code to the address.
  final VoidCallback onEmailCorrected;

  /// How the exchange of data is going, in one line.
  final String syncStatus;

  /// Exchanges the data now; null while an exchange is running.
  final VoidCallback? onSyncRequested;
  final VoidCallback onSignedOut;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final account = this.account;
    final codeSentTo = this.codeSentTo;

    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 4, bottom: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ScreenHeader(title: 'Konto', onBack: onBack),
                if (!ready)
                  const SizedBox.shrink()
                else if (account != null) ...[
                  SettingsGroup(
                    children: [
                      LinkRow(
                        icon: const RowIcon(
                          icon: Icons.person_outline,
                          background: AppColors.brand100,
                          foreground: AppColors.brand700,
                        ),
                        label: 'Zalogowano',
                        value: account.email,
                      ),
                    ],
                  ),
                  SettingsGroup(
                    title: 'Synchronizacja',
                    note:
                        'Dane są zapisane na telefonie. Na konto trafiają, '
                        'gdy jest internet, i stamtąd na inne Twoje '
                        'urządzenia. Zdjęcia zostają na razie tylko na '
                        'telefonie.',
                    children: [
                      LinkRow(
                        icon: const RowIcon(
                          icon: Icons.sync,
                          background: AppColors.sageLight,
                          foreground: AppColors.sageInk,
                        ),
                        label: 'Stan',
                        value: syncStatus,
                      ),
                      ActionRow(
                        label: 'Synchronizuj teraz',
                        onTap: onSyncRequested,
                      ),
                    ],
                  ),
                  SettingsGroup(
                    note: 'Po wylogowaniu dane zostają na tym telefonie.',
                    children: [
                      ActionRow(
                        label: 'Wyloguj',
                        destructive: true,
                        onTap: onSignedOut,
                      ),
                    ],
                  ),
                ] else if (codeSentTo == null)
                  SettingsGroup(
                    // Its own key, so the code's field does not start with
                    // the text of this one.
                    key: const ValueKey('email'),
                    note:
                        'Na ten adres przyjdzie kod do logowania, bez '
                        'hasła. Pierwsze logowanie zakłada konto. Konto '
                        'trzyma kopię Twoich danych i przenosi je między '
                        'urządzeniami.',
                    children: [
                      SettingsRow(
                        label: 'E-mail',
                        child: SizedBox(
                          width: 210,
                          child: SettingsTextField(
                            label: 'Adres e-mail',
                            value: email,
                            placeholder: 'ty@example.com',
                            keyboardType: TextInputType.emailAddress,
                            onChanged: onEmailChanged,
                          ),
                        ),
                      ),
                      ActionRow(
                        label: busy ? 'Wysyłam…' : 'Wyślij kod',
                        onTap: busy ? null : onCodeRequested,
                      ),
                    ],
                  )
                else
                  SettingsGroup(
                    key: const ValueKey('code'),
                    note: 'Kod wysłaliśmy na adres $codeSentTo.',
                    children: [
                      SettingsRow(
                        label: 'Kod z e-maila',
                        child: SizedBox(
                          width: 130,
                          child: SettingsTextField(
                            label: 'Kod z e-maila',
                            value: code,
                            autofocus: true,
                            keyboardType: TextInputType.number,
                            onChanged: onCodeChanged,
                          ),
                        ),
                      ),
                      ActionRow(
                        label: busy ? 'Loguję…' : 'Zaloguj',
                        onTap: busy ? null : onSignedIn,
                      ),
                      ActionRow(
                        label: 'Zmień adres',
                        onTap: busy ? null : onEmailCorrected,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
