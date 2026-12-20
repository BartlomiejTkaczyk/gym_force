import 'package:gym_force/shared/account/domain/entities/account.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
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
    final l10n = context.l10n;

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
                ScreenHeader(title: l10n.settingAccountTitle, onBack: onBack),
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
                        label: l10n.settingAccountSignedIn,
                        value: account.email,
                      ),
                    ],
                  ),
                  SettingsGroup(
                    title: l10n.settingSyncTitle,
                    note: l10n.settingSyncNote,
                    children: [
                      LinkRow(
                        icon: const RowIcon(
                          icon: Icons.sync,
                          background: AppColors.sageLight,
                          foreground: AppColors.sageInk,
                        ),
                        label: l10n.settingSyncState,
                        value: syncStatus,
                      ),
                      ActionRow(
                        label: l10n.settingSyncNow,
                        onTap: onSyncRequested,
                      ),
                    ],
                  ),
                  SettingsGroup(
                    note: l10n.settingAccountSignOutNote,
                    children: [
                      ActionRow(
                        label: l10n.settingAccountSignOut,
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
                    note: l10n.settingAccountEmailNote,
                    children: [
                      SettingsRow(
                        label: l10n.settingAccountEmail,
                        child: SizedBox(
                          width: 210,
                          child: SettingsTextField(
                            label: l10n.settingAccountEmailField,
                            value: email,
                            placeholder: l10n.settingAccountEmailPlaceholder,
                            keyboardType: TextInputType.emailAddress,
                            onChanged: onEmailChanged,
                          ),
                        ),
                      ),
                      ActionRow(
                        label: busy
                            ? l10n.settingAccountSending
                            : l10n.settingAccountSendCode,
                        onTap: busy ? null : onCodeRequested,
                      ),
                    ],
                  )
                else
                  SettingsGroup(
                    key: const ValueKey('code'),
                    note: l10n.settingAccountCodeSent(codeSentTo),
                    children: [
                      SettingsRow(
                        label: l10n.settingAccountCode,
                        child: SizedBox(
                          width: 130,
                          child: SettingsTextField(
                            label: l10n.settingAccountCode,
                            value: code,
                            autofocus: true,
                            keyboardType: TextInputType.number,
                            onChanged: onCodeChanged,
                          ),
                        ),
                      ),
                      ActionRow(
                        label: busy
                            ? l10n.settingAccountSigningIn
                            : l10n.settingAccountSignIn,
                        onTap: busy ? null : onSignedIn,
                      ),
                      ActionRow(
                        label: l10n.settingAccountChangeEmail,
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
